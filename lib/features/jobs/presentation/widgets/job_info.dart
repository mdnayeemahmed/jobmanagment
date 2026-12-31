import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/monogram.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/presentation/widgets/deadline_meter.dart';
import 'package:material_ui/material_ui.dart';

/// Everything a job says about itself.
class JobInfo extends StatelessWidget {
  const JobInfo({super.key, required this.job});
  final Job job;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroPanel(
          underStatusBar: false,
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Builder(
            builder: (context) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Monogram(job.company, size: 60),
                const SizedBox(height: 18),
                Text(job.title, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 6),
                Text(
                  '${job.company} · ${job.location}',
                  style: const TextStyle(fontSize: 15, color: Color(0xCCFFFFFF)),
                ),
                const SizedBox(height: 18),
                Text(
                  l.salaryRange(context.number(job.salaryMin), context.number(job.salaryMax)),
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColor.lime),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      DeadlineMeter(job: job),
                      const SizedBox(height: 10),
                      InfoRow(
                        icon: Icons.work_outline,
                        text: '${job.type.label(l)} · ${job.category.label(l)}',
                      ),
                      InfoRow(icon: Icons.groups_outlined, text: l.vacancyCount(job.vacancies)),
                      InfoRow(
                        icon: Icons.event_available,
                        text: l.opensAt(context.dateTime(job.openingDate)),
                      ),
                    ],
                  ),
                ),
              ),
              TextSection(title: l.description, text: job.description),
              TextSection(title: l.requirements, text: job.requirements),
              TextSection(title: l.qualifications, text: job.qualifications),
              TextSection(title: l.experience, text: job.experience),
            ],
          ),
        ),
      ],
    );
  }
}
