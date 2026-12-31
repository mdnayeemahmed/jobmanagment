part of 'application_bloc.dart';

@freezed
abstract class ApplicationState with _$ApplicationState {
  const factory ApplicationState({
    @Default(ViewStatus.initial) ViewStatus status,
    String? uid,
    @Default(<JobApplication>[]) List<JobApplication> items,
    Object? cursor,
    @Default(false) bool hasMore,
    @Default(false) bool loadingMore,
    Failure? failure,

    /// Outcome of the last submission.
    @Default(ViewStatus.initial) ViewStatus submitStatus,
    JobApplication? submitted,
    Failure? submitFailure,
  }) = _ApplicationState;
}
