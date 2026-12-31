import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/features/admin/data/models/dashboard_stats_model.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

abstract class AdminRemoteDataSource {
  Future<DashboardStatsModel> getStats(String adminId);
}

class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  const AdminRemoteDataSourceImpl(this._firestore);
  final FirebaseFirestore _firestore;

  static Future<int> _count(Query<Map<String, dynamic>> query) async =>
      (await query.count().get()).count ?? 0;

  /// Server-side counts: no job or application document is downloaded.
  @override
  Future<DashboardStatsModel> getStats(String adminId) async {
    final published = _firestore
        .collection('jobs')
        .where('postedBy', isEqualTo: adminId)
        .where('status', isEqualTo: JobStatus.published.code);
    final applications = _firestore.collection('applications').where('postedBy', isEqualTo: adminId);
    final counts = await Future.wait([
      _count(published),
      _count(published.where('deadline', isGreaterThan: Timestamp.now())),
      for (final status in ApplicationStatus.values)
        _count(applications.where('status', isEqualTo: status.code)),
    ]);
    return DashboardStatsModel(
      publishedJobs: counts[0],
      openJobs: counts[1],
      applicationsByStatus: counts.sublist(2),
    );
  }
}
