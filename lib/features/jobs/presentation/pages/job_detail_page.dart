import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/job_info.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/widgets/bookmark_button.dart';
import 'package:material_ui/material_ui.dart';

class JobDetailPage extends StatefulWidget {
  const JobDetailPage({super.key, required this.jobId});
  final String jobId;

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  late final bool _isAdmin = context.read<AuthBloc>().state.user?.isAdmin ?? false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() => context.read<JobDetailCubit>().load(
    widget.jobId,
    seekerId: _isAdmin ? null : context.read<AuthBloc>().state.user?.uid,
  );

  @override
  Widget build(BuildContext context) {
    return BlocListener<ApplicationBloc, ApplicationState>(
      listenWhen: (a, b) => a.submitStatus != b.submitStatus && b.submitted?.jobId == widget.jobId,
      listener: (context, _) => context.read<JobDetailCubit>().markApplied(),
      child: BlocBuilder<JobDetailCubit, JobDetailState>(
        builder: (context, state) {
          final job = state.job;
          return Scaffold(
            appBar: heroAppBar(
              context,
              title: context.l10n.jobDetails,
              actions: [if (job != null && !_isAdmin) BookmarkButton(job: job, savedColor: AppColor.lime)],
            ),
            body: state.status == ViewStatus.failure
                ? FailureView(failure: state.failure ?? const UnknownFailure(), onRetry: _load)
                : job == null
                ? const LoadingView()
                : RefreshIndicator(
                    onRefresh: _load,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: JobInfo(job: job),
                    ),
                  ),
            bottomNavigationBar: job == null || _isAdmin ? null : _applyBar(context, job, state.hasApplied),
          );
        },
      ),
    );
  }

  Widget _applyBar(BuildContext context, Job job, bool hasApplied) {
    final l = context.l10n;
    final now = DateTime.now();
    final label = hasApplied
        ? l.alreadyApplied
        : job.acceptsApplications(now)
        ? l.applyNow
        : job.status == JobStatus.published && !job.isExpired(now)
        ? l.notOpenYet
        : l.applicationsClosed;
    return SafeArea(
      minimum: const EdgeInsets.all(16),
      child: FilledButton(
        onPressed: hasApplied || !job.acceptsApplications(now)
            ? null
            : () => context.push(AppRoutes.apply(job.id)),
        child: Text(label),
      ),
    );
  }
}
