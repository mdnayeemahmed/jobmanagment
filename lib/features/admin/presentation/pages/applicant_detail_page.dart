import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/scheduler_bloc.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_detail_cubit.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/interview_card.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/submitted_cv_tile.dart';
import 'package:jobmanagment/features/cv_management/presentation/widgets/cv_feedback.dart';
import 'package:material_ui/material_ui.dart';

/// The admin's review page for one application.
class ApplicantDetailPage extends StatefulWidget {
  const ApplicantDetailPage({super.key, required this.applicationId});
  final String applicationId;

  @override
  State<ApplicantDetailPage> createState() => _ApplicantDetailPageState();
}

class _ApplicantDetailPageState extends State<ApplicantDetailPage> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() => context.read<ApplicationDetailCubit>().load(widget.applicationId);

  void _onResult(ViewStatus status, Failure? failure) {
    if (status == ViewStatus.failure) AppSnackbar.failure(context, failure ?? const UnknownFailure());
    if (status == ViewStatus.success) {
      AppSnackbar.success(context, context.l10n.applicationUpdated);
      _load();
    }
  }

  Future<void> _changeStatus(JobApplication application, ApplicationStatus status) async {
    final l = context.l10n;
    final yes = await confirm(
      context,
      title: l.updateStatus,
      message: l.updateStatusMessage(application.applicant.name, status.label(l)),
      action: l.updateStatus,
    );
    if (yes && mounted) context.read<AdminBloc>().add(AdminEvent.statusUpdateRequested(application, status));
  }

  Future<void> _cancelInterview(JobApplication application) async {
    final l = context.l10n;
    final yes = await confirm(
      context,
      title: l.cancelInterview,
      message: l.cancelInterviewMessage,
      action: l.cancelInterview,
    );
    if (yes && mounted) context.read<SchedulerBloc>().add(SchedulerEvent.cancelRequested(application));
  }

  Future<void> _openInterviewForm() async {
    await context.push(AppRoutes.interviewForm(widget.applicationId));
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AdminBloc, AdminState>(
          listenWhen: (a, b) => a.actionStatus != b.actionStatus,
          listener: (_, state) => _onResult(state.actionStatus, state.actionFailure),
        ),
        BlocListener<SchedulerBloc, SchedulerState>(
          listener: (_, state) => _onResult(state.status, state.failure),
        ),
      ],
      child: CvFeedback(
        child: Scaffold(
          appBar: heroAppBar(context, title: context.l10n.applicantDetails),
          body: BlocBuilder<ApplicationDetailCubit, ApplicationDetailState>(
            builder: (context, state) {
              if (state.status == ViewStatus.failure) {
                return FailureView(failure: state.failure ?? const UnknownFailure(), onRetry: _load);
              }
              final application = state.application;
              return application == null
                  ? const LoadingView()
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: _content(context, application, state.interview),
                    );
            },
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, JobApplication application, Interview? interview) {
    final l = context.l10n;
    final applicant = application.applicant;
    final hasInterview = interview != null && interview.isActive;
    const soft = TextStyle(color: Color(0xCCFFFFFF));
    final hero = HeroPanel(
      underStatusBar: false,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 26),
      child: Row(
        children: [
          Monogram(applicant.name, size: 64, round: true),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  applicant.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
                Text(
                  application.jobTitle,
                  style: const TextStyle(fontWeight: FontWeight.w700, color: AppColor.lime),
                ),
                const SizedBox(height: 6),
                Text(applicant.email, style: soft),
                if (applicant.phone.isNotEmpty) Text(applicant.phone, style: soft),
                if (application.appliedAt != null)
                  Text(l.appliedAt(context.dateTime(application.appliedAt!)), style: soft),
              ],
            ),
          ),
        ],
      ),
    );
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SubmittedCvTile(application: application),
        const SizedBox(height: 20),
        Text(l.status, style: context.heading),
        const SizedBox(height: 8),
        BlocBuilder<AdminBloc, AdminState>(
          builder: (_, admin) => Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final status in ApplicationStatus.values)
                // "Interview scheduled" is set by scheduling one, so it is only shown.
                if (ApplicationStatus.manual.contains(status) || status == application.status)
                  ChoiceChip(
                    label: Text(status.label(l)),
                    selected: status == application.status,
                    onSelected: admin.actionStatus == ViewStatus.loading
                        ? null
                        : (_) {
                            if (status != application.status) _changeStatus(application, status);
                          },
                  ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (hasInterview)
          InterviewCard(
            interview: interview,
            actions: [
              TextButton(onPressed: _openInterviewForm, child: Text(l.reschedule)),
              TextButton(onPressed: () => _cancelInterview(application), child: Text(l.cancelInterview)),
            ],
          )
        else
          OutlinedButton.icon(
            onPressed: _openInterviewForm,
            icon: const Icon(Icons.event_available),
            label: Text(l.scheduleInterview),
          ),
        TextSection(title: l.coverLetter, text: application.coverLetter),
        ChipSection(title: l.skills, items: applicant.skills),
        TextSection(title: l.qualifications, text: applicant.qualifications.join('\n')),
        TextSection(title: l.workExperience, text: applicant.experience.join('\n')),
        TextSection(title: l.certifications, text: applicant.certifications.join('\n')),
      ],
    );
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        hero,
        Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 32), child: details),
      ],
    );
  }
}
