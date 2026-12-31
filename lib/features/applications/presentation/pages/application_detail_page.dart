import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_detail_cubit.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/application_journey.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/interview_card.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/submitted_cv_tile.dart';
import 'package:jobmanagment/features/cv_management/presentation/widgets/cv_feedback.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// The job seeker's view of one application and its interview.
class ApplicationDetailPage extends StatefulWidget {
  const ApplicationDetailPage({super.key, required this.applicationId});
  final String applicationId;

  @override
  State<ApplicationDetailPage> createState() => _ApplicationDetailPageState();
}

class _ApplicationDetailPageState extends State<ApplicationDetailPage> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() => context.read<ApplicationDetailCubit>().load(widget.applicationId);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return CvFeedback(
      child: Scaffold(
        appBar: heroAppBar(context, title: l.applicationDetails),
        body: BlocBuilder<ApplicationDetailCubit, ApplicationDetailState>(
          builder: (context, state) {
            if (state.status == ViewStatus.failure) {
              return FailureView(failure: state.failure ?? const UnknownFailure(), onRetry: _load);
            }
            final application = state.application;
            if (application == null) return const LoadingView();
            return RefreshIndicator(
              onRefresh: () {
                context.read<NotificationBloc>().add(const NotificationEvent.syncRequested());
                return _load();
              },
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _hero(context, application),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _body(context, application, state.interview),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, JobApplication application) => HeroPanel(
    underStatusBar: false,
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 26),
    child: Row(
      children: [
        Monogram(application.company, size: 56),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                application.jobTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 4),
              Text(application.company, style: const TextStyle(color: Color(0xCCFFFFFF))),
              if (application.appliedAt != null)
                Text(
                  context.l10n.appliedAt(context.dateTime(application.appliedAt!)),
                  style: const TextStyle(fontSize: 13, color: Color(0xCCFFFFFF)),
                ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _body(BuildContext context, JobApplication application, Interview? interview) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (interview != null) ...[InterviewCard(interview: interview), const SizedBox(height: 12)],
        JourneyTimeline(status: application.status),
        const SizedBox(height: 12),
        SubmittedCvTile(application: application),
        TextSection(title: l.coverLetter, text: application.coverLetter),
        const SizedBox(height: 20),
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.job(application.jobId)),
          child: Text(l.viewJob),
        ),
      ],
    );
  }
}
