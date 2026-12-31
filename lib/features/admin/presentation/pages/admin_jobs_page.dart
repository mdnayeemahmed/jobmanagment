import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:jobmanagment/features/admin/presentation/widgets/filter_bar.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_bloc.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/job_card.dart';
import 'package:material_ui/material_ui.dart';

class AdminJobsPage extends StatefulWidget {
  const AdminJobsPage({super.key});

  @override
  State<AdminJobsPage> createState() => _AdminJobsPageState();
}

class _AdminJobsPageState extends State<AdminJobsPage> {
  late final JobBloc _bloc = context.read<JobBloc>();

  @override
  void initState() {
    super.initState();
    final uid = context.read<AuthBloc>().state.user?.uid;
    if (uid != null) _bloc.add(JobEvent.loadRequested(adminId: uid));
  }

  Future<void> _openForm([Job? job]) async {
    await context.push(AppRoutes.jobForm, extra: job);
    if (mounted) _bloc.add(const JobEvent.refreshRequested());
  }

  Future<void> _change(Job job, JobStatus status, String action) async {
    final yes = await confirm(
      context,
      title: action,
      message: context.l10n.changeJobStatusMessage(job.title, status.label(context.l10n)),
      action: action,
    );
    if (yes) _bloc.add(JobEvent.statusChangeRequested(job, status));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: heroAppBar(context, title: l.manageJobs, large: true),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openForm,
        icon: const Icon(Icons.add),
        label: Text(l.createJob),
      ),
      body: BlocConsumer<JobBloc, JobState>(
        listenWhen: (a, b) => a.actionStatus != b.actionStatus,
        listener: (context, state) {
          if (state.actionStatus == ViewStatus.failure) AppSnackbar.failure(context, state.actionFailure!);
          if (state.actionStatus == ViewStatus.success) AppSnackbar.success(context, l.jobUpdated);
        },
        builder: (context, state) => Column(
          children: [
            FilterBar<JobStatus>(
              values: JobStatus.values,
              selected: state.statusFilter,
              label: (s) => s.label(l),
              onSelected: (s) => _bloc.add(JobEvent.statusFilterChanged(s)),
            ),
            Expanded(
              child: PagedList<Job>(
                status: state.status,
                items: state.jobs,
                failure: state.failure,
                hasMore: state.hasMore,
                loadingMore: state.loadingMore,
                emptyMessage: l.noAdminJobs,
                emptyIcon: Icons.work_off_outlined,
                onRefresh: () => _bloc.add(const JobEvent.refreshRequested()),
                onLoadMore: () => _bloc.add(const JobEvent.nextPageRequested()),
                itemBuilder: (context, job) => JobCard(
                  job: job,
                  showStatus: true,
                  onTap: () => context.push(AppRoutes.job(job.id)),
                  trailing: _menu(context, job),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menu(BuildContext context, Job job) {
    final l = context.l10n;
    PopupMenuItem<VoidCallback> item(String label, VoidCallback run) =>
        PopupMenuItem(value: run, child: Text(label));
    return PopupMenuButton<VoidCallback>(
      onSelected: (run) => run(),
      itemBuilder: (_) => [
        if (job.status != JobStatus.draft)
          item(l.navApplicants, () => context.push(AppRoutes.jobApplicants(job.id))),
        if (job.status != JobStatus.archived) item(l.edit, () => _openForm(job)),
        if (job.status == JobStatus.draft || job.status == JobStatus.closed)
          item(l.publish, () => _change(job, JobStatus.published, l.publish)),
        if (job.status == JobStatus.published)
          item(l.closeJob, () => _change(job, JobStatus.closed, l.closeJob)),
        if (job.status != JobStatus.archived)
          item(l.archive, () => _change(job, JobStatus.archived, l.archive)),
      ],
    );
  }
}
