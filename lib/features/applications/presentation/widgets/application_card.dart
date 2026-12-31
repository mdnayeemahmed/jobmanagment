import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/presentation/widgets/application_journey.dart';
import 'package:material_ui/material_ui.dart';

/// One application in a list: the company for job seekers, the person for admins.
class ApplicationCard extends StatelessWidget {
  const ApplicationCard({super.key, required this.application, required this.onTap, this.forAdmin = false});
  final JobApplication application;
  final VoidCallback onTap;
  final bool forAdmin;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final a = application;
    final muted = TextStyle(fontSize: 13, color: context.color.textSecondary);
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
                children: [
                  Monogram(forAdmin ? a.applicant.name : a.company, round: forAdmin),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          forAdmin ? a.applicant.name : a.jobTitle,
                          style: context.heading?.copyWith(fontSize: 17),
                        ),
                        const SizedBox(height: 2),
                        Text(forAdmin ? a.jobTitle : a.company, style: muted.copyWith(fontSize: 13.5)),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: context.color.textSecondary),
                ],
              ),
              const SizedBox(height: 16),
              JourneyBar(status: a.status),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  StatusChip(label: a.status.label(l), tint: a.status.tint),
                  if (a.appliedAt != null) Text(l.appliedAt(context.dateTime(a.appliedAt!)), style: muted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
