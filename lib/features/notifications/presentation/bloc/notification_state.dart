part of 'notification_bloc.dart';

@freezed
abstract class NotificationState with _$NotificationState {
  const factory NotificationState({
    @Default(ViewStatus.initial) ViewStatus status,
    String? uid,
    @Default(ReminderSettings()) ReminderSettings settings,
    @Default(ReminderPermission(granted: false, exact: false)) ReminderPermission permission,
    @Default(<PendingReminder>[]) List<PendingReminder> pending,

    /// A tapped reminder waiting for the session check before it opens a page.
    ReminderTap? tap,
    Failure? failure,
  }) = _NotificationState;
}
