import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/deadline_meter.dart';
import 'package:material_ui/material_ui.dart';

class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.job,
    required this.onTap,
    this.trailing,
    this.footer,
    this.showStatus = false,
    this.applied = false,
  });
  final Job job;
  final VoidCallback onTap;
  final Widget? trailing;

  /// Extra controls at the bottom of the card, such as the reminder switch.
  final Widget? footer;
  final bool showStatus;
  final bool applied;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final muted = TextStyle(fontSize: 13.5, color: context.color.textSecondary);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Monogram(job.company),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(job.title, style: context.heading?.copyWith(fontSize: 17)),
                        const SizedBox(height: 2),
                        Text('${job.company} · ${job.location}', style: muted),
                      ],
                    ),
                  ),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 14),
              Text(
                l.salaryRange(context.number(job.salaryMin), context.number(job.salaryMax)),
                style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (applied) StatusChip(label: l.alreadyApplied, tint: AppColor.success),
                  if (showStatus) StatusChip(label: job.status.label(l), tint: job.status.tint),
                  StatusChip(label: job.type.label(l), tint: AppColor.info),
                  StatusChip(label: job.category.label(l), tint: AppColor.neutral),
                ],
              ),
              const SizedBox(height: 16),
              DeadlineMeter(job: job),
              ?footer,
            ],
          ),
        ),
      ),
    );
  }
}
