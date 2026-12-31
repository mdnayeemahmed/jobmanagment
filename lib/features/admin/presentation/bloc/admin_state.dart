part of 'admin_bloc.dart';

@freezed
abstract class AdminState with _$AdminState {
  const factory AdminState({
    @Default(ViewStatus.initial) ViewStatus dashboardStatus,
    DashboardStats? stats,
    Failure? dashboardFailure,

    // Applicant list
    @Default(ViewStatus.initial) ViewStatus status,
    String? adminId,
    String? jobId,
    ApplicationStatus? statusFilter,
    @Default(<JobApplication>[]) List<JobApplication> applicants,
    Object? cursor,
    @Default(false) bool hasMore,
    @Default(false) bool loadingMore,
    Failure? failure,

    /// Outcome of the last status update.
    @Default(ViewStatus.initial) ViewStatus actionStatus,
    Failure? actionFailure,
  }) = _AdminState;
}
