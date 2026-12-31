import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/validators.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/scheduler_bloc.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_detail_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Schedules an interview, or changes the one already scheduled.
class InterviewFormPage extends StatefulWidget {
  const InterviewFormPage({super.key, required this.applicationId});
  final String applicationId;

  @override
  State<InterviewFormPage> createState() => _InterviewFormPageState();
}

class _InterviewFormPageState extends State<InterviewFormPage> {
  final _form = GlobalKey<FormState>();
  final _location = TextEditingController();
  final _link = TextEditingController();
  final _instructions = TextEditingController();
  DateTime? _at;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() => context.read<ApplicationDetailCubit>().load(widget.applicationId);

  @override
  void dispose() {
    _location.dispose();
    _link.dispose();
    _instructions.dispose();
    super.dispose();
  }

  void _fill(Interview? interview) {
    if (interview == null || !interview.isActive) return;
    _location.text = interview.location;
    _link.text = interview.meetingLink;
    _instructions.text = interview.instructions;
    setState(() => _at = interview.scheduledAt.toLocal());
  }

  void _submit(JobApplication application) {
    final at = _at;
    if (!_form.currentState!.validate()) return;
    if (at == null) return AppSnackbar.failure(context, const ValidationFailure(FailureCode.interviewInPast));
    context.read<SchedulerBloc>().add(
      SchedulerEvent.scheduleRequested(
        application,
        Interview(
          applicationId: application.id,
          jobTitle: application.jobTitle,
          company: application.company,
          scheduledAt: at.toUtc(),
          location: _location.text.trim(),
          meetingLink: _link.text.trim(),
          instructions: _instructions.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: heroAppBar(context, title: l.scheduleInterview),
      body: BlocConsumer<ApplicationDetailCubit, ApplicationDetailState>(
        listenWhen: (a, b) => a.status != b.status && b.status == ViewStatus.success,
        listener: (_, state) => _fill(state.interview),
        builder: (context, detail) {
          if (detail.status == ViewStatus.failure) {
            return FailureView(failure: detail.failure ?? const UnknownFailure(), onRetry: _load);
          }
          final application = detail.application;
          if (application == null) return const LoadingView();
          return Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    Monogram(application.applicant.name, size: 52, round: true),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(application.applicant.name, style: Theme.of(context).textTheme.titleLarge),
                          Text(application.jobTitle, style: TextStyle(color: context.color.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: const Icon(Icons.event_outlined),
                    title: Text(l.interviewTime),
                    subtitle: Text(_at == null ? l.notSet : context.dateTime(_at!)),
                    trailing: const Icon(Icons.edit_calendar_outlined),
                    onTap: () async {
                      final picked = await pickDateTime(context, initial: _at);
                      if (picked != null) setState(() => _at = picked);
                    },
                  ),
                ),
                const SizedBox(height: 16),
                AppTextInputField(controller: _location, label: l.interviewLocation, maxLength: 300),
                AppTextInputField(
                  controller: _link,
                  label: l.meetingLink,
                  hint: 'https://',
                  keyboardType: TextInputType.url,
                  validator: Validators(l).optionalHttpsLink,
                ),
                AppTextInputField(
                  controller: _instructions,
                  label: l.instructions,
                  maxLines: 4,
                  maxLength: 5000,
                ),
                BlocConsumer<SchedulerBloc, SchedulerState>(
                  listener: (context, state) {
                    if (state.failure != null) AppSnackbar.failure(context, state.failure!);
                    if (state.status == ViewStatus.success) {
                      AppSnackbar.success(context, l.interviewSaved);
                      context.pop();
                    }
                  },
                  builder: (_, state) => LoadingButton(
                    label: l.saveInterview,
                    loading: state.status == ViewStatus.loading,
                    onPressed: () => _submit(application),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
