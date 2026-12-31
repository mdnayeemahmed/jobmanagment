part of 'job_bloc.dart';

@freezed
abstract class JobState with _$JobState {
  const factory JobState({
    @Default(ViewStatus.initial) ViewStatus status,
    @Default(<Job>[]) List<Job> jobs,
    @Default(JobFilter()) JobFilter filter,
    JobStatus? statusFilter,
    String? adminId,
    Object? cursor,
    @Default(false) bool hasMore,
    @Default(false) bool loadingMore,
    Failure? failure,

    /// Outcome of the last create, edit or status change.
    @Default(ViewStatus.initial) ViewStatus actionStatus,
    Failure? actionFailure,
  }) = _JobState;
}
