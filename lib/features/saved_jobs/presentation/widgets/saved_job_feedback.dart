import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/bloc/saved_job_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Confirms bookmark changes from any page, and offers reminders while off.
class SavedJobFeedback extends StatelessWidget {
  const SavedJobFeedback({super.key, required this.router, required this.child});
  final GoRouter router;
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<SavedJobBloc, SavedJobState>(
    listenWhen: (a, b) =>
        (b.failure != null && a.failure != b.failure && b.items.isNotEmpty) ||
        (a.revision != b.revision && b.change == SavedJobChange.saved),
    listener: (context, state) {
      if (state.failure case final failure?) return AppSnackbar.failure(context, failure);
      final remindersOn = context.read<NotificationBloc>().state.settings.enabled;
      AppSnackbar.success(
        context,
        remindersOn ? context.l10n.jobSaved : context.l10n.jobSavedNoReminders,
        action: remindersOn
            ? null
            : SnackBarAction(
                label: context.l10n.turnOn,
                textColor: Colors.white,
                onPressed: () => router.push(AppRoutes.reminders),
              ),
      );
    },
    child: child,
  );
}
