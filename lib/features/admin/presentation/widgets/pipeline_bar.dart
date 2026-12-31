import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:material_ui/material_ui.dart';

/// Every application as one bar, split by status, with a row for each status.
class PipelineBar extends StatelessWidget {
  const PipelineBar({super.key, required this.stats});
  final DashboardStats stats;

  int _count(ApplicationStatus status) => stats.applicationsByStatus[status] ?? 0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final total = stats.applications;
    return Column(
      children: [
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: SizedBox(
              height: 18,
              child: total == 0
                  ? ColoredBox(color: context.color.border, child: const SizedBox.expand())
                  : Row(
                      spacing: 3,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final status in ApplicationStatus.values)
                          if (_count(status) > 0)
                            Expanded(
                              flex: _count(status),
                              child: ColoredBox(color: context.color.readable(status.tint)),
                            ),
                      ],
                    ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (final status in ApplicationStatus.values)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(
              children: [
                Container(
                  width: 11,
                  height: 11,
                  decoration: BoxDecoration(
                    color: context.color.readable(status.tint),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(status.label(l))),
                if (total > 0)
                  Text(
                    context.percent(_count(status) / total),
                    style: TextStyle(color: context.color.textSecondary),
                  ),
                SizedBox(
                  width: 48,
                  child: Text(
                    context.number(_count(status)),
                    textAlign: TextAlign.end,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
