import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';

/// Decides which reminders should exist right now. Pure logic, no side effects.
class PlanRemindersUseCase {
  const PlanRemindersUseCase();

  /// iOS keeps at most 64 pending notifications per app; the soonest ones win.
  static const maxPending = 60;

  List<Reminder> call({
    required String uid,
    required ReminderSettings settings,
    required List<SavedJob> savedJobs,
    required Set<String> appliedJobIds,
    required List<Interview> interviews,
    required DateTime now,
  }) {
    final reminders = <Reminder>[];

    void add(ReminderKind kind, String targetId, String title, DateTime eventAt) {
      final reminder = Reminder(uid: uid, kind: kind, targetId: targetId, title: title, eventAt: eventAt);
      if (settings.allows(kind) && reminder.fireAt.isAfter(now)) reminders.add(reminder);
    }

    for (final saved in savedJobs) {
      final job = saved.job;
      if (job == null || !saved.reminderEnabled) continue;
      if (job.status != JobStatus.published || appliedJobIds.contains(saved.jobId)) continue;
      for (final kind in ReminderKind.values.where((k) => k.target == ReminderTarget.job)) {
        add(kind, job.id, job.title, job.deadline);
      }
    }
    for (final interview in interviews.where((i) => i.isActive)) {
      for (final kind in ReminderKind.values.where((k) => k.target == ReminderTarget.application)) {
        add(kind, interview.applicationId, interview.jobTitle, interview.scheduledAt);
      }
    }

    reminders.sort((a, b) => a.fireAt.compareTo(b.fireAt));
    return reminders.take(maxPending).toList();
  }
}
