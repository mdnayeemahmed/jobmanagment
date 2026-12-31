import 'package:dartz/dartz.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/applications/domain/repositories/application_repository.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';
import 'package:jobmanagment/features/notifications/domain/repositories/notification_repository.dart';
import 'package:jobmanagment/features/notifications/domain/usecases/plan_reminders_usecase.dart';
import 'package:jobmanagment/features/saved_jobs/domain/repositories/saved_job_repository.dart';

class InitializeNotificationsUseCase {
  const InitializeNotificationsUseCase(this._repository);
  final NotificationRepository _repository;

  Stream<ReminderTap> get taps => _repository.taps;

  /// Returns the reminder that launched the app, if any.
  ResultFuture<ReminderTap?> call() async =>
      (await _repository.initialize()).fold((f) async => Left(f), (_) => _repository.launchTap());
}

/// Schedules, reschedules and cancels so that the device matches Firestore.
class ScheduleNotificationUseCase {
  const ScheduleNotificationUseCase(
    this._notifications,
    this._savedJobs,
    this._applications,
    this._plan, {
    this.now = DateTime.now,
  });
  final NotificationRepository _notifications;
  final SavedJobRepository _savedJobs;
  final ApplicationRepository _applications;
  final PlanRemindersUseCase _plan;
  final DateTime Function() now;

  /// If the latest data cannot be read, pending reminders are left as they are.
  ResultFuture<void> call(String uid) async {
    Failure? failure;
    T? take<T>(Either<Failure, T> result) => result.fold((f) {
      failure = f;
      return null;
    }, (value) => value);

    final settings = take(await _notifications.getSettings(uid));
    if (settings == null) return Left(failure!);
    if (!settings.enabled) return _notifications.cancelAll();

    final permission = take(await _notifications.getPermission());
    if (permission == null) return Left(failure!);
    if (!permission.granted) return const Left(PermissionFailure(FailureCode.notificationsDenied));

    final saved = take(await _savedJobs.getSavedJobs(uid));
    if (saved == null) return Left(failure!);

    final applied = take(
      await _applications.getAppliedJobIds(
        uid,
        saved.where((s) => s.reminderEnabled && s.job != null).map((s) => s.jobId),
      ),
    );
    if (applied == null) return Left(failure!);

    final interviews = take(await _applications.getMyInterviews(uid));
    if (interviews == null) return Left(failure!);

    return _notifications.reconcile(
      _plan(
        uid: uid,
        settings: settings,
        savedJobs: saved,
        appliedJobIds: applied,
        interviews: interviews,
        now: now(),
      ),
    );
  }
}

/// Cancels a job's deadline reminders at once, without needing the network.
class CancelJobRemindersUseCase {
  const CancelJobRemindersUseCase(this._repository);
  final NotificationRepository _repository;

  ResultFuture<void> call(String uid, String jobId) => _repository.cancel([
    for (final kind in ReminderKind.values)
      if (kind.target == ReminderTarget.job) Reminder.idFor(uid, kind, jobId),
  ]);
}

class CancelAllRemindersUseCase {
  const CancelAllRemindersUseCase(this._repository);
  final NotificationRepository _repository;
  ResultFuture<void> call() => _repository.cancelAll();
}

class GetPendingRemindersUseCase {
  const GetPendingRemindersUseCase(this._repository);
  final NotificationRepository _repository;
  ResultFuture<List<PendingReminder>> call() => _repository.getPending();
}

class ReminderSettingsUseCase {
  const ReminderSettingsUseCase(this._repository);
  final NotificationRepository _repository;
  ResultFuture<ReminderSettings> load(String uid) => _repository.getSettings(uid);
  ResultFuture<void> save(String uid, ReminderSettings settings) => _repository.saveSettings(uid, settings);
}

class ReminderPermissionUseCase {
  const ReminderPermissionUseCase(this._repository);
  final NotificationRepository _repository;
  ResultFuture<ReminderPermission> check() => _repository.getPermission();
  ResultFuture<ReminderPermission> request() => _repository.requestPermission();
  ResultFuture<ReminderPermission> requestExact() => _repository.requestExactAlarms();
  ResultFuture<void> openSettings() => _repository.openSystemSettings();
}
