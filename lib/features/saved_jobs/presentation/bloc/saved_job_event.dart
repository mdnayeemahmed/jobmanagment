part of 'saved_job_bloc.dart';

@freezed
sealed class SavedJobEvent with _$SavedJobEvent {
  const factory SavedJobEvent.loadRequested(String uid) = SavedJobLoadRequested;
  const factory SavedJobEvent.toggled(Job job) = SavedJobToggled;
  const factory SavedJobEvent.removed(String jobId) = SavedJobRemoved;
  const factory SavedJobEvent.reminderChanged(String jobId, {required bool enabled}) =
      SavedJobReminderChanged;
  const factory SavedJobEvent.cleared() = SavedJobCleared;
}
