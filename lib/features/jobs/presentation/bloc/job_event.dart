part of 'job_bloc.dart';

@freezed
sealed class JobEvent with _$JobEvent {
  /// Loads the first page: published jobs, or an admin's own when [adminId] is set.
  const factory JobEvent.loadRequested({String? adminId}) = JobLoadRequested;
  const factory JobEvent.refreshRequested() = JobRefreshRequested;
  const factory JobEvent.nextPageRequested() = JobNextPageRequested;
  const factory JobEvent.filterChanged(JobFilter filter) = JobFilterChanged;
  const factory JobEvent.statusFilterChanged(JobStatus? status) = JobStatusFilterChanged;
  const factory JobEvent.saveRequested(Job job) = JobSaveRequested;
  const factory JobEvent.statusChangeRequested(Job job, JobStatus status) = JobStatusChangeRequested;
}
