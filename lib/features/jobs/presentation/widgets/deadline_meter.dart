import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:material_ui/material_ui.dart';

/// Shows how much time is left to apply. The colour warms as the deadline nears.
class DeadlineMeter extends StatelessWidget {
  const DeadlineMeter({super.key, required this.job});
  final Job job;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    final left = job.deadline.difference(now);
    final total = job.deadline.difference(job.openingDate);
    final over = job.isExpired(now) || job.status == JobStatus.closed || job.status == JobStatus.archived;
    final fraction = over || total.inMinutes <= 0 ? 0.0 : (left.inMinutes / total.inMinutes).clamp(0.04, 1.0);

    final tint = over
        ? AppColor.neutral
        : left.inHours < 24
        ? AppColor.error
        : left.inDays < 3
        ? AppColor.warning
        : AppColor.success;
    final color = context.color.readable(tint);
    final label = over
        ? l.applicationsClosed
        : left.inHours < 1
        ? l.closingSoon
        : left.inHours < 48
        ? l.hoursLeft(left.inHours)
        : l.daysLeft(left.inDays);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: LinearProgressIndicator(
            value: fraction,
            minHeight: 5,
            color: color,
            backgroundColor: context.color.tint(tint),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 12,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color),
            ),
            Text(
              context.dateTime(job.deadline),
              style: TextStyle(fontSize: 13, color: context.color.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}
