import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/widgets/app_text_input_field.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';
import 'package:material_ui/material_ui.dart';

class JobFilterSheet extends StatefulWidget {
  const JobFilterSheet({super.key, required this.initial});
  final JobFilter initial;

  static Future<JobFilter?> show(BuildContext context, JobFilter initial) => showModalBottomSheet<JobFilter>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    useRootNavigator: true,
    builder: (_) => JobFilterSheet(initial: initial),
  );

  @override
  State<JobFilterSheet> createState() => _JobFilterSheetState();
}

class _JobFilterSheetState extends State<JobFilterSheet> {
  late final _location = TextEditingController(text: widget.initial.location);
  late final _salary = TextEditingController(text: widget.initial.minSalary?.toString() ?? '');
  late JobCategory? _category = widget.initial.category;
  late JobType? _type = widget.initial.type;

  @override
  void dispose() {
    _location.dispose();
    _salary.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.filters, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          AppTextInputField(controller: _location, label: l.city, hint: l.cityHint),
          DropdownButtonFormField<JobCategory?>(
            initialValue: _category,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.category),
            items: [
              DropdownMenuItem(child: Text(l.any)),
              for (final c in JobCategory.values) DropdownMenuItem(value: c, child: Text(c.label(l))),
            ],
            onChanged: (v) => _category = v,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<JobType?>(
            initialValue: _type,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.jobType),
            items: [
              DropdownMenuItem(child: Text(l.any)),
              for (final t in JobType.values) DropdownMenuItem(value: t, child: Text(t.label(l))),
            ],
            onChanged: (v) => _type = v,
          ),
          const SizedBox(height: 16),
          AppTextInputField(controller: _salary, label: l.minSalary, digitsOnly: true, maxLength: 9),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, JobFilter(query: widget.initial.query)),
                  child: Text(l.clear),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(
                    context,
                    JobFilter(
                      query: widget.initial.query,
                      location: _location.text.trim(),
                      category: _category,
                      type: _type,
                      minSalary: int.tryParse(_salary.text),
                    ),
                  ),
                  child: Text(l.applyFilters),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
