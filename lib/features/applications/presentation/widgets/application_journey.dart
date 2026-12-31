import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:material_ui/material_ui.dart';

/// Where an application stands on the way from "submitted" to a decision.
extension JourneyStep on ApplicationStatus {
  static const count = 5;

  /// Selected and rejected share the last step.
  int get step => this == ApplicationStatus.rejected ? count - 1 : index;
}

/// Five short bars for lists.
class JourneyBar extends StatelessWidget {
  const JourneyBar({super.key, required this.status});
  final ApplicationStatus status;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      children: [
        for (var i = 0; i < JourneyStep.count; i++) ...[
          if (i > 0) const SizedBox(width: 5),
          Expanded(
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: i <= status.step ? context.color.readable(status.tint) : context.color.border,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

/// The full journey with named steps, for the details page.
class JourneyTimeline extends StatelessWidget {
  const JourneyTimeline({super.key, required this.status});
  final ApplicationStatus status;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final decided = status == ApplicationStatus.selected || status == ApplicationStatus.rejected;
    final labels = [
      for (final s in ApplicationStatus.values.take(JourneyStep.count - 1)) s.label(l),
      decided ? status.label(l) : l.decision,
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.progress, style: context.heading),
            const SizedBox(height: 14),
            for (final (i, label) in labels.indexed) _row(context, i, label, last: i == labels.length - 1),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, int i, String label, {required bool last}) {
    final color = context.color;
    final current = i == status.step;
    // A rejection says nothing about which steps in between took place.
    final done = i < status.step && (status != ApplicationStatus.rejected || i == 0);
    final tint = status == ApplicationStatus.rejected ? color.readable(AppColor.error) : color.primary;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: current
                      ? tint
                      : done
                      ? AppColor.lime
                      : null,
                  border: current || done ? null : Border.all(color: color.border, width: 2),
                ),
                child: current && status == ApplicationStatus.rejected
                    ? const Icon(Icons.close, size: 16, color: Colors.white)
                    : current
                    ? Icon(Icons.circle, size: 9, color: color.isDarkMode ? AppColor.ink : AppColor.lime)
                    : done
                    ? const Icon(Icons.check, size: 16, color: AppColor.forest)
                    : null,
              ),
              if (!last) Expanded(child: Container(width: 2, color: done ? AppColor.lime : color.border)),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3, bottom: 18),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: current ? FontWeight.w800 : FontWeight.w500,
                  color: current || done ? null : color.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
