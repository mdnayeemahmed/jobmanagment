import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/notifications/data/datasources/notification_local_datasource.dart';
import 'package:jobmanagment/features/notifications/data/datasources/reminder_settings_datasource.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';
import 'package:jobmanagment/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  const NotificationRepositoryImpl(this._local, this._settings);
  final NotificationLocalDataSource _local;
  final ReminderSettingsDataSource _settings;

  @override
  Stream<ReminderTap> get taps => _local.taps;

  @override
  ResultFuture<void> initialize() => guard(_local.initialize);

  @override
  ResultFuture<ReminderTap?> launchTap() => guard(_local.launchTap);

  @override
  ResultFuture<ReminderPermission> getPermission() => guard(_local.getPermission);

  @override
  ResultFuture<ReminderPermission> requestPermission() => guard(_local.requestPermission);

  @override
  ResultFuture<ReminderPermission> requestExactAlarms() => guard(_local.requestExactAlarms);

  @override
  ResultFuture<void> openSystemSettings() => guard(_local.openSystemSettings);

  @override
  ResultFuture<ReminderSettings> getSettings(String uid) => guard(() async => _settings.load(uid));

  @override
  ResultFuture<void> saveSettings(String uid, ReminderSettings settings) =>
      guard(() => _settings.save(uid, settings));

  @override
  ResultFuture<void> reconcile(List<Reminder> reminders) => guard(() => _local.reconcile(reminders));

  @override
  ResultFuture<void> cancel(Iterable<int> ids) => guard(() => _local.cancel(ids));

  @override
  ResultFuture<void> cancelAll() => guard(_local.cancelAll);

  @override
  ResultFuture<List<PendingReminder>> getPending() => guard(_local.getPending);
}
