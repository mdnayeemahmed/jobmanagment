part of 'saved_job_bloc.dart';

enum SavedJobChange { loaded, saved, removed, reminder }

@freezed
abstract class SavedJobState with _$SavedJobState {
  const SavedJobState._();

  const factory SavedJobState({
    @Default(ViewStatus.initial) ViewStatus status,
    String? uid,
    @Default(<SavedJob>[]) List<SavedJob> items,
    Failure? failure,

    /// What the last confirmed change was; [revision] makes each one distinct so
    /// listeners can react by updating reminders.
    SavedJobChange? change,
    String? changedJobId,
    @Default(0) int revision,
  }) = _SavedJobState;

  bool isSaved(String jobId) => items.any((s) => s.jobId == jobId);
}
