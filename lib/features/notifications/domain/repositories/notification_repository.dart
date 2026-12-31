import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';

abstract class NotificationRepository {
  ResultFuture<void> initialize();
  Stream<ReminderTap> get taps;

  /// The reminder that started the app from a terminated state, if any.
  ResultFuture<ReminderTap?> launchTap();

  ResultFuture<ReminderPermission> getPermission();
  ResultFuture<ReminderPermission> requestPermission();
  ResultFuture<ReminderPermission> requestExactAlarms();
  ResultFuture<void> openSystemSettings();

  ResultFuture<ReminderSettings> getSettings(String uid);
  ResultFuture<void> saveSettings(String uid, ReminderSettings settings);

  /// Makes the device's pending notifications match [reminders] exactly.
  ResultFuture<void> reconcile(List<Reminder> reminders);
  ResultFuture<void> cancel(Iterable<int> ids);
  ResultFuture<void> cancelAll();
  ResultFuture<List<PendingReminder>> getPending();
}
