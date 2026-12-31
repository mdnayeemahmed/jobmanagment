part of 'admin_bloc.dart';

@freezed
sealed class AdminEvent with _$AdminEvent {
  const factory AdminEvent.dashboardRequested(String adminId) = AdminDashboardRequested;
  const factory AdminEvent.applicantsRequested(String adminId, {String? jobId, ApplicationStatus? status}) =
      AdminApplicantsRequested;
  const factory AdminEvent.nextApplicantsRequested() = AdminNextApplicantsRequested;
  const factory AdminEvent.statusUpdateRequested(JobApplication application, ApplicationStatus status) =
      AdminStatusUpdateRequested;
}
