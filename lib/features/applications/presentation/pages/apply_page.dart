import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:jobmanagment/features/cv_management/presentation/widgets/cv_feedback.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ApplyPage extends StatefulWidget {
  const ApplyPage({super.key, required this.jobId});
  final String jobId;

  @override
  State<ApplyPage> createState() => _ApplyPageState();
}

class _ApplyPageState extends State<ApplyPage> {
  final _letter = TextEditingController();
  String? _cvId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    context.read<JobDetailCubit>().load(widget.jobId);
    final uid = context.read<AuthBloc>().state.user?.uid;
    if (uid != null) context.read<CvBloc>().add(CvEvent.loadRequested(uid));
  }

  @override
  void dispose() {
    _letter.dispose();
    super.dispose();
  }

  void _submit(Job job, CvState cvs) {
    final user = context.read<AuthBloc>().state.user;
    if (user == null) return;
    context.read<ApplicationBloc>().add(
      ApplicationEvent.submitted(
        user: user,
        job: job,
        cv: cvs.cvs.where((c) => c.id == _cvId).firstOrNull,
        coverLetter: _letter.text,
      ),
    );
  }

  Future<void> _onSubmitted(BuildContext context, ApplicationState state) async {
    if (state.submitStatus == ViewStatus.failure) {
      return AppSnackbar.failure(context, state.submitFailure!);
    }
    if (state.submitStatus != ViewStatus.success) return;
    final l = context.l10n;
    final router = GoRouter.of(context);
    await showDialog<void>(
      context: context,
      builder: (dialog) => AlertDialog(
        icon: const Icon(Icons.check_circle_outline, size: 40),
        title: Text(l.applicationSent),
        content: Text(l.applicationSentMessage(state.submitted!.jobTitle)),
        actions: [FilledButton(onPressed: () => Navigator.pop(dialog), child: Text(l.viewApplications))],
      ),
    );
    router.go(AppRoutes.applications);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return MultiBlocListener(
      listeners: [
        BlocListener<ApplicationBloc, ApplicationState>(
          listenWhen: (a, b) => a.submitStatus != b.submitStatus,
          listener: _onSubmitted,
        ),
        // Preselect the newest CV, which is also the one just uploaded.
        BlocListener<CvBloc, CvState>(
          listenWhen: (a, b) => a.cvs != b.cvs,
          listener: (_, state) => setState(() => _cvId = state.cvs.firstOrNull?.id),
        ),
      ],
      child: CvFeedback(
        child: Scaffold(
          appBar: heroAppBar(context, title: l.applyForJob),
          body: BlocBuilder<JobDetailCubit, JobDetailState>(
            builder: (context, detail) {
              if (detail.status == ViewStatus.failure) {
                return FailureView(failure: detail.failure ?? const UnknownFailure(), onRetry: _load);
              }
              final job = detail.job;
              if (job == null) return const LoadingView();
              return BlocBuilder<CvBloc, CvState>(
                builder: (context, cvs) => ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(job.title, style: Theme.of(context).textTheme.titleLarge),
                    InfoRow(icon: Icons.event_busy, text: l.deadlineAt(context.dateTime(job.deadline))),
                    const SizedBox(height: 20),
                    Text(l.chooseCv, style: context.heading),
                    InfoRow(icon: Icons.info_outline, text: l.cvFrozen),
                    const SizedBox(height: 8),
                    if (cvs.status == ViewStatus.failure)
                      FailureView(failure: cvs.failure!, onRetry: _load)
                    else if (cvs.status == ViewStatus.loading || cvs.status == ViewStatus.initial)
                      const LoadingView()
                    else
                      RadioGroup<String>(
                        groupValue: _cvId,
                        onChanged: (id) => setState(() => _cvId = id),
                        child: Column(
                          children: [
                            for (final cv in cvs.cvs)
                              Card(
                                clipBehavior: Clip.antiAlias,
                                margin: const EdgeInsets.only(bottom: 10),
                                child: RadioListTile(
                                  value: cv.id,
                                  title: Text(cv.fileName),
                                  subtitle: Text(
                                    l.cvMeta(cv.version, context.number((cv.sizeBytes / 1024).ceil())),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    OutlinedButton.icon(
                      onPressed: cvs.busy
                          ? null
                          : () => context.read<CvBloc>().add(const CvEvent.uploadRequested()),
                      icon: const Icon(Icons.upload_file),
                      label: Text(cvs.busy ? l.uploading : l.uploadCv),
                    ),
                    const SizedBox(height: 24),
                    AppTextInputField(
                      controller: _letter,
                      label: l.coverLetterOptional,
                      maxLines: 6,
                      maxLength: 5000,
                    ),
                    BlocBuilder<ApplicationBloc, ApplicationState>(
                      builder: (_, state) => LoadingButton(
                        label: l.submitApplication,
                        loading: state.submitStatus == ViewStatus.loading,
                        onPressed: _cvId == null || cvs.busy ? null : () => _submit(job, cvs),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
