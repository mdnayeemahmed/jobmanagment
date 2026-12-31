part of 'notification_bloc.dart';

@freezed
sealed class NotificationEvent with _$NotificationEvent {
  const factory NotificationEvent.initialized() = NotificationInitialized;

  /// A job seeker signed in: load their settings and match their reminders.
  const factory NotificationEvent.sessionStarted(String uid) = NotificationSessionStarted;
  const factory NotificationEvent.sessionEnded() = NotificationSessionEnded;

  /// Makes the device match the latest Firestore data.
  const factory NotificationEvent.syncRequested() = NotificationSyncRequested;
  const factory NotificationEvent.jobRemindersCancelled(String jobId) = NotificationJobRemindersCancelled;
  const factory NotificationEvent.enabledChanged({required bool enabled}) = NotificationEnabledChanged;
  const factory NotificationEvent.kindChanged(ReminderKind kind, {required bool enabled}) =
      NotificationKindChanged;
  const factory NotificationEvent.exactAlarmsRequested() = NotificationExactAlarmsRequested;
  const factory NotificationEvent.systemSettingsRequested() = NotificationSystemSettingsRequested;
  const factory NotificationEvent.tapped(ReminderTap tap) = NotificationTapped;

  /// The app has navigated to the tapped reminder's page.
  const factory NotificationEvent.tapHandled() = NotificationTapHandled;
}
