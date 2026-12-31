import 'package:equatable/equatable.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';

class DashboardStats extends Equatable {
  const DashboardStats({
    required this.publishedJobs,
    required this.openJobs,
    required this.applicationsByStatus,
  });

  final int publishedJobs;

  /// Published jobs whose deadline has not passed.
  final int openJobs;
  final Map<ApplicationStatus, int> applicationsByStatus;

  int get applications => applicationsByStatus.values.fold(0, (a, b) => a + b);
  int get shortlisted => applicationsByStatus[ApplicationStatus.shortlisted] ?? 0;

  @override
  List<Object?> get props => [publishedJobs, openJobs, applicationsByStatus];
}
