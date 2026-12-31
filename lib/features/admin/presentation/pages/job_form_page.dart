import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/utils/validators.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/loading_button.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Creates a job, or edits [job].
class JobFormPage extends StatefulWidget {
  const JobFormPage({super.key, this.job});
  final Job? job;

  @override
  State<JobFormPage> createState() => _JobFormPageState();
}

class _JobFormPageState extends State<JobFormPage> {
  final _form = GlobalKey<FormState>();
  late final Job? _job = widget.job;
  late final _title = TextEditingController(text: _job?.title);
  late final _company = TextEditingController(text: _job?.company);
  late final _description = TextEditingController(text: _job?.description);
  late final _requirements = TextEditingController(text: _job?.requirements);
  late final _qualifications = TextEditingController(text: _job?.qualifications);
  late final _experience = TextEditingController(text: _job?.experience);
  late final _salaryMin = TextEditingController(text: _job?.salaryMin.toString());
  late final _salaryMax = TextEditingController(text: _job?.salaryMax.toString());
  late final _location = TextEditingController(text: _job?.location);
  late final _vacancies = TextEditingController(text: '${_job?.vacancies ?? 1}');
  late JobCategory _category = _job?.category ?? JobCategory.engineering;
  late JobType _type = _job?.type ?? JobType.fullTime;
  late DateTime _opening = _job?.openingDate.toLocal() ?? DateTime.now();
  late DateTime? _deadline = _job?.deadline.toLocal();

  @override
  void dispose() {
    for (final c in [
      _title, _company, _description, _requirements, _qualifications, _experience, _salaryMin, //
      _salaryMax, _location, _vacancies,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save(JobStatus status) {
    final deadline = _deadline;
    final valid = _form.currentState!.validate();
    if (!valid || deadline == null) {
      return AppSnackbar.failure(context, const ValidationFailure(FailureCode.invalidInput));
    }
    final uid = context.read<AuthBloc>().state.user?.uid;
    if (uid == null) return;
    context.read<JobBloc>().add(
      JobEvent.saveRequested(
        Job(
          id: _job?.id ?? '',
          title: _title.text.trim(),
          company: _company.text.trim(),
          description: _description.text.trim(),
          requirements: _requirements.text.trim(),
          qualifications: _qualifications.text.trim(),
          experience: _experience.text.trim(),
          salaryMin: int.parse(_salaryMin.text),
          salaryMax: int.parse(_salaryMax.text),
          location: _location.text.trim(),
          category: _category,
          type: _type,
          vacancies: int.parse(_vacancies.text),
          openingDate: _opening.toUtc(),
          deadline: deadline.toUtc(),
          status: status,
          postedBy: _job?.postedBy ?? uid,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final validate = Validators(l);
    final isDraft = _job == null || _job.status == JobStatus.draft;
    return BlocConsumer<JobBloc, JobState>(
      listenWhen: (a, b) => a.actionStatus != b.actionStatus,
      listener: (context, state) {
        if (state.actionStatus == ViewStatus.failure) AppSnackbar.failure(context, state.actionFailure!);
        if (state.actionStatus == ViewStatus.success) {
          AppSnackbar.success(context, l.jobUpdated);
          context.pop();
        }
      },
      builder: (context, state) {
        final busy = state.actionStatus == ViewStatus.loading;
        return Scaffold(
          appBar: heroAppBar(context, title: _job == null ? l.createJob : l.editJob),
          body: Form(
            key: _form,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextInputField(
                    controller: _title,
                    label: l.jobTitle,
                    maxLength: 120,
                    validator: validate.required,
                  ),
                  AppTextInputField(
                    controller: _company,
                    label: l.company,
                    maxLength: 120,
                    validator: validate.required,
                  ),
                  AppTextInputField(
                    controller: _location,
                    label: l.city,
                    hint: l.cityHint,
                    maxLength: 120,
                    validator: validate.required,
                  ),
                  DropdownButtonFormField<JobCategory>(
                    initialValue: _category,
                    isExpanded: true,
                    decoration: InputDecoration(labelText: l.category),
                    items: [
                      for (final c in JobCategory.values) DropdownMenuItem(value: c, child: Text(c.label(l))),
                    ],
                    onChanged: (v) => _category = v!,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<JobType>(
                    initialValue: _type,
                    isExpanded: true,
                    decoration: InputDecoration(labelText: l.jobType),
                    items: [
                      for (final t in JobType.values) DropdownMenuItem(value: t, child: Text(t.label(l))),
                    ],
                    onChanged: (v) => _type = v!,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextInputField(
                          controller: _salaryMin,
                          label: l.salaryFrom,
                          digitsOnly: true,
                          maxLength: 9,
                          validator: validate.wholeNumber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextInputField(
                          controller: _salaryMax,
                          label: l.salaryTo,
                          digitsOnly: true,
                          maxLength: 9,
                          validator: (v) => validate.wholeNumber(v, min: int.tryParse(_salaryMin.text) ?? 0),
                        ),
                      ),
                    ],
                  ),
                  AppTextInputField(
                    controller: _vacancies,
                    label: l.vacancies,
                    digitsOnly: true,
                    maxLength: 4,
                    validator: (v) => validate.wholeNumber(v, min: 1),
                  ),
                  _DateTile(
                    label: l.openingDate,
                    value: _opening,
                    onTap: () async {
                      final picked = await pickDateTime(context, initial: _opening, allowPast: true);
                      if (picked != null) setState(() => _opening = picked);
                    },
                  ),
                  _DateTile(
                    label: l.deadline,
                    value: _deadline,
                    onTap: () async {
                      final picked = await pickDateTime(context, initial: _deadline);
                      if (picked != null) setState(() => _deadline = picked);
                    },
                  ),
                  const SizedBox(height: 8),
                  AppTextInputField(
                    controller: _description,
                    label: l.description,
                    maxLines: 5,
                    maxLength: 10000,
                    validator: validate.required,
                  ),
                  AppTextInputField(
                    controller: _requirements,
                    label: l.requirements,
                    maxLines: 4,
                    maxLength: 10000,
                  ),
                  AppTextInputField(
                    controller: _qualifications,
                    label: l.qualifications,
                    maxLines: 3,
                    maxLength: 5000,
                  ),
                  AppTextInputField(controller: _experience, label: l.experience, maxLength: 1000),
                  LoadingButton(
                    label: isDraft ? l.publish : l.saveChanges,
                    loading: busy,
                    onPressed: () => _save(isDraft ? JobStatus.published : _job.status),
                  ),
                  if (isDraft) ...[
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: busy ? null : () => _save(JobStatus.draft),
                      child: Text(l.saveDraft),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({required this.label, required this.value, required this.onTap});
  final String label;
  final DateTime? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      leading: const Icon(Icons.event_outlined),
      title: Text(label),
      subtitle: Text(value == null ? context.l10n.notSet : context.dateTime(value!)),
      trailing: const Icon(Icons.edit_calendar_outlined),
      onTap: onTap,
    ),
  );
}
