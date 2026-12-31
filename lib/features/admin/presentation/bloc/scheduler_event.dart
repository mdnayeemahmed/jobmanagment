part of 'scheduler_bloc.dart';

@freezed
sealed class SchedulerEvent with _$SchedulerEvent {
  /// Schedules an interview, or replaces the current one.
  const factory SchedulerEvent.scheduleRequested(JobApplication application, Interview interview) =
      SchedulerScheduleRequested;
  const factory SchedulerEvent.cancelRequested(JobApplication application) = SchedulerCancelRequested;
}
