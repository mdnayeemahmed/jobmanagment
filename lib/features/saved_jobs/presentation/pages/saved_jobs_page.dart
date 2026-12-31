import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/job_card.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/bloc/saved_job_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SavedJobsPage extends StatelessWidget {
  const SavedJobsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: heroAppBar(
        context,
        title: l.savedJobs,
        large: true,
        actions: [
          IconButton(
            tooltip: l.reminderSettings,
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push(AppRoutes.reminders),
          ),
        ],
      ),
      body: BlocBuilder<SavedJobBloc, SavedJobState>(
        builder: (context, state) => PagedList<SavedJob>(
          status: state.status,
          items: state.items,
          failure: state.failure,
          emptyMessage: l.noSavedJobs,
          emptyIcon: Icons.bookmark_outline,
          onRefresh: () {
            final uid = state.uid;
            if (uid == null) return;
            context.read<SavedJobBloc>().add(SavedJobEvent.loadRequested(uid));
            context.read<NotificationBloc>().add(const NotificationEvent.syncRequested());
          },
          itemBuilder: _item,
        ),
      ),
    );
  }

  Widget _item(BuildContext context, SavedJob saved) {
    final l = context.l10n;
    final bloc = context.read<SavedJobBloc>();
    final remove = IconButton(
      tooltip: l.unsave,
      icon: const Icon(Icons.bookmark_remove_outlined),
      onPressed: () => bloc.add(SavedJobEvent.removed(saved.jobId)),
    );
    final job = saved.job;
    if (job == null) {
      return Card(
        child: ListTile(title: Text(l.jobUnavailable), trailing: remove),
      );
    }
    final open = job.status == JobStatus.published && !job.isExpired(DateTime.now());
    return BlocSelector<ApplicationBloc, ApplicationState, bool>(
      selector: (state) => state.items.any((a) => a.jobId == saved.jobId),
      builder: (context, applied) => JobCard(
        job: job,
        applied: applied,
        showStatus: job.status != JobStatus.published,
        onTap: () => context.push(AppRoutes.job(job.id)),
        trailing: remove,
        // Closed jobs and jobs already applied for have no deadline to remember.
        footer: open && !applied
            ? SwitchListTile(
                dense: true,
                contentPadding: const EdgeInsets.only(right: 8),
                title: Text(l.remindDeadline),
                value: saved.reminderEnabled,
                onChanged: (on) => bloc.add(SavedJobEvent.reminderChanged(saved.jobId, enabled: on)),
              )
            : null,
      ),
    );
  }
}
