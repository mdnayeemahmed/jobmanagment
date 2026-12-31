import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';

abstract class AdminRepository {
  ResultFuture<DashboardStats> getStats(String adminId);
}
