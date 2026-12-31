import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/routes/shell_scaffold.dart';
import 'package:jobmanagment/core/routes/splash_page.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/scheduler_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/pages/admin_account_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/admin_jobs_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/applicant_detail_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/applicants_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/dashboard_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/interview_form_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/job_form_page.dart';
import 'package:jobmanagment/features/admin/presentation/pages/reports_page.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_detail_cubit.dart';
import 'package:jobmanagment/features/applications/presentation/pages/application_detail_page.dart';
import 'package:jobmanagment/features/applications/presentation/pages/apply_page.dart';
import 'package:jobmanagment/features/applications/presentation/pages/my_applications_page.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/pages/forgot_password_page.dart';
import 'package:jobmanagment/features/authentication/presentation/pages/login_page.dart';
import 'package:jobmanagment/features/authentication/presentation/pages/register_page.dart';
import 'package:jobmanagment/features/authentication/presentation/pages/verify_email_page.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:jobmanagment/features/cv_management/presentation/pages/cv_page.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_bloc.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:jobmanagment/features/jobs/presentation/pages/home_page.dart';
import 'package:jobmanagment/features/jobs/presentation/pages/job_detail_page.dart';
import 'package:jobmanagment/features/notifications/presentation/pages/reminder_settings_page.dart';
import 'package:jobmanagment/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:jobmanagment/features/profile/presentation/pages/profile_page.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/pages/saved_jobs_page.dart';
import 'package:jobmanagment/injection_container.dart';
import 'package:material_ui/material_ui.dart';

GoRouter createRouter(AuthBloc auth) => GoRouter(
  initialLocation: AppRoutes.splash,
  refreshListenable: _StreamListenable(auth.stream),
  redirect: (_, state) => AppRoutes.redirect(auth.state, state.matchedLocation),
  routes: [
    GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashPage()),
    GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginPage()),
    GoRoute(path: AppRoutes.register, builder: (_, _) => const RegisterPage()),
    GoRoute(path: AppRoutes.forgotPassword, builder: (_, _) => const ForgotPasswordPage()),
    GoRoute(path: AppRoutes.verifyEmail, builder: (_, _) => const VerifyEmailPage()),

    // ------------------------------------------------------------ job seeker
    StatefulShellRoute.indexedStack(
      builder: (context, _, shell) => ShellScaffold(
        shell: shell,
        tabs: [
          (Icons.work_outline, context.l10n.navJobs),
          (Icons.bookmark_outline, context.l10n.navSaved),
          (Icons.assignment_outlined, context.l10n.navApplications),
          (Icons.person_outline, context.l10n.navProfile),
        ],
      ),
      branches: [
        _branch(
          AppRoutes.home,
          BlocProvider(
            create: (_) => sl<JobBloc>()..add(const JobEvent.loadRequested()),
            child: const HomePage(),
          ),
        ),
        _branch(AppRoutes.saved, const SavedJobsPage()),
        _branch(AppRoutes.applications, const MyApplicationsPage()),
        _branch(AppRoutes.profile, const ProfilePage()),
      ],
    ),
    GoRoute(
      path: '/jobs/:id',
      builder: (_, state) => BlocProvider(
        create: (_) => sl<JobDetailCubit>(),
        child: JobDetailPage(jobId: state.pathParameters['id']!),
      ),
      routes: [
        GoRoute(
          path: 'apply',
          builder: (_, state) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => sl<JobDetailCubit>()),
              BlocProvider(create: (_) => sl<CvBloc>()),
            ],
            child: ApplyPage(jobId: state.pathParameters['id']!),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/applications/:id',
      builder: (_, state) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => sl<ApplicationDetailCubit>()),
          BlocProvider(create: (_) => sl<CvBloc>()),
        ],
        child: ApplicationDetailPage(applicationId: state.pathParameters['id']!),
      ),
    ),
    GoRoute(path: AppRoutes.editProfile, builder: (_, _) => const EditProfilePage()),
    GoRoute(
      path: AppRoutes.cvs,
      builder: (_, _) => BlocProvider(create: (_) => sl<CvBloc>(), child: const CvPage()),
    ),
    GoRoute(path: AppRoutes.reminders, builder: (_, _) => const ReminderSettingsPage()),

    // --------------------------------------------------------- administrator
    StatefulShellRoute.indexedStack(
      builder: (context, _, shell) => ShellScaffold(
        shell: shell,
        tabs: [
          (Icons.dashboard_outlined, context.l10n.navDashboard),
          (Icons.work_outline, context.l10n.navJobs),
          (Icons.people_outline, context.l10n.navApplicants),
          (Icons.person_outline, context.l10n.navAccount),
        ],
      ),
      branches: [
        _branch(AppRoutes.admin, BlocProvider(create: (_) => sl<AdminBloc>(), child: const DashboardPage())),
        _branch(
          AppRoutes.adminJobs,
          BlocProvider(create: (_) => sl<JobBloc>(), child: const AdminJobsPage()),
        ),
        _branch(
          AppRoutes.adminApplicants,
          BlocProvider(create: (_) => sl<AdminBloc>(), child: const ApplicantsPage()),
        ),
        _branch(AppRoutes.adminAccount, const AdminAccountPage()),
      ],
    ),
    GoRoute(
      path: AppRoutes.jobForm,
      builder: (_, state) => BlocProvider(
        create: (_) => sl<JobBloc>(),
        child: JobFormPage(job: state.extra as Job?),
      ),
    ),
    GoRoute(
      path: AppRoutes.reports,
      builder: (_, _) => BlocProvider(create: (_) => sl<AdminBloc>(), child: const ReportsPage()),
    ),
    GoRoute(
      path: '/admin/job-applicants/:id',
      builder: (_, state) => BlocProvider(
        create: (_) => sl<AdminBloc>(),
        child: ApplicantsPage(jobId: state.pathParameters['id']),
      ),
    ),
    GoRoute(
      path: '/admin/applicant/:id',
      builder: (_, state) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => sl<ApplicationDetailCubit>()),
          BlocProvider(create: (_) => sl<AdminBloc>()),
          BlocProvider(create: (_) => sl<SchedulerBloc>()),
          BlocProvider(create: (_) => sl<CvBloc>()),
        ],
        child: ApplicantDetailPage(applicationId: state.pathParameters['id']!),
      ),
      routes: [
        GoRoute(
          path: 'interview',
          builder: (_, state) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => sl<ApplicationDetailCubit>()),
              BlocProvider(create: (_) => sl<SchedulerBloc>()),
            ],
            child: InterviewFormPage(applicationId: state.pathParameters['id']!),
          ),
        ),
      ],
    ),
  ],
  errorBuilder: (context, _) => Scaffold(
    appBar: AppBar(),
    body: Center(child: Text(context.l10n.errNotFound)),
  ),
);

StatefulShellBranch _branch(String path, Widget page) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => page)],
);

/// Re-runs the redirect whenever the session changes.
class _StreamListenable extends ChangeNotifier {
  _StreamListenable(Stream<Object?> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }
  late final StreamSubscription<Object?> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
