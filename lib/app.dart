import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/localization/locale_cubit.dart';
import 'package:jobmanagment/core/routes/app_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/theme/app_theme.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:jobmanagment/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/bloc/saved_job_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/widgets/saved_job_feedback.dart';
import 'package:jobmanagment/injection_container.dart';
import 'package:jobmanagment/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  late final AuthBloc _auth = sl<AuthBloc>();
  late final NotificationBloc _notifications = sl<NotificationBloc>();
  late final GoRouter _router = createRouter(_auth);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notifications.add(const NotificationEvent.initialized());
    _auth.add(const AuthEvent.started());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _router.dispose();
    _auth.close();
    _notifications.close();
    super.dispose();
  }

  /// Coming back may mean a new time zone, a changed permission or new data.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _notifications.add(const NotificationEvent.syncRequested());
  }

  void _onUserChanged(BuildContext context, AppUser? user) {
    final profile = context.read<ProfileBloc>()..add(const ProfileEvent.cleared());
    final saved = context.read<SavedJobBloc>()..add(const SavedJobEvent.cleared());
    final applications = context.read<ApplicationBloc>()..add(const ApplicationEvent.cleared());

    if (user != null) profile.add(ProfileEvent.loadRequested(user));
    if (user == null || user.isAdmin) {
      _notifications.add(const NotificationEvent.sessionEnded());
      return;
    }
    saved.add(SavedJobEvent.loadRequested(user.uid));
    applications.add(ApplicationEvent.loadRequested(user.uid));
    _notifications.add(NotificationEvent.sessionStarted(user.uid));
  }

  /// Opens the page of a tapped reminder once the session is known. While nobody
  /// is signed in the tap waits; a tap for another account is dropped.
  Future<void> _openTappedReminder() async {
    final tap = _notifications.state.tap;
    final user = _auth.state.user;
    if (tap == null || user == null) return;
    _notifications.add(const NotificationEvent.tapHandled());
    if (tap.uid != user.uid || user.isAdmin || !user.emailVerified) return;

    // On a cold start the router is still leaving the splash or login page.
    const starting = {AppRoutes.splash, AppRoutes.login};
    for (var i = 0; i < 100; i++) {
      if (!starting.contains(_router.routerDelegate.currentConfiguration.uri.path)) break;
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    if (!mounted) return;
    await _router.push(
      tap.target == ReminderTarget.job ? AppRoutes.job(tap.targetId) : AppRoutes.application(tap.targetId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<LocaleCubit>()),
        BlocProvider.value(value: _auth),
        BlocProvider.value(value: _notifications),
        BlocProvider(create: (_) => sl<ProfileBloc>()),
        BlocProvider(create: (_) => sl<SavedJobBloc>()),
        BlocProvider(create: (_) => sl<ApplicationBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<AuthBloc, AuthState>(
            listenWhen: (a, b) => b.isKnown && (!a.isKnown || a.user != b.user),
            listener: (context, state) {
              _onUserChanged(context, state.user);
              _openTappedReminder();
            },
          ),
          BlocListener<NotificationBloc, NotificationState>(
            listenWhen: (a, b) => b.tap != null && a.tap != b.tap,
            listener: (_, _) => _openTappedReminder(),
          ),
          // Bookmark changes update the reminders.
          BlocListener<SavedJobBloc, SavedJobState>(
            listenWhen: (a, b) => a.revision != b.revision,
            listener: (_, state) {
              switch (state.change) {
                case SavedJobChange.saved || SavedJobChange.reminder:
                  _notifications.add(const NotificationEvent.syncRequested());
                case SavedJobChange.removed:
                  _notifications.add(NotificationEvent.jobRemindersCancelled(state.changedJobId!));
                case SavedJobChange.loaded || null:
                  break;
              }
            },
          ),
          // Applying ends that job's deadline reminders.
          BlocListener<ApplicationBloc, ApplicationState>(
            listenWhen: (a, b) => a.submitStatus != b.submitStatus && b.submitStatus == ViewStatus.success,
            listener: (_, state) =>
                _notifications.add(NotificationEvent.jobRemindersCancelled(state.submitted!.jobId)),
          ),
          // Reminder texts follow the app language.
          BlocListener<LocaleCubit, Locale>(
            listener: (_, _) => _notifications.add(const NotificationEvent.syncRequested()),
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(375, 844),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, _) => BlocBuilder<LocaleCubit, Locale>(
            builder: (_, locale) => MaterialApp.router(
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
              locale: locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              routerConfig: _router,
              // A tap outside a field closes the keyboard: the iPhone number pad has no "Done" key.
              builder: (_, child) => GestureDetector(
                excludeFromSemantics: true,
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: SavedJobFeedback(router: _router, child: child!),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
