import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';

class DashboardStatsModel {
  const DashboardStatsModel({
    required this.publishedJobs,
    required this.openJobs,
    required this.applicationsByStatus,
  });
  final int publishedJobs;
  final int openJobs;

  /// Counts in the order of [ApplicationStatus.values].
  final List<int> applicationsByStatus;

  DashboardStats toEntity() => DashboardStats(
    publishedJobs: publishedJobs,
    openJobs: openJobs,
    applicationsByStatus: Map.fromIterables(ApplicationStatus.values, applicationsByStatus),
  );
}
