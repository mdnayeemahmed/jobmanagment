import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';
import 'package:jobmanagment/features/admin/domain/repositories/admin_repository.dart';

class GetDashboardStatsUseCase {
  const GetDashboardStatsUseCase(this._repository);
  final AdminRepository _repository;
  ResultFuture<DashboardStats> call(String adminId) => _repository.getStats(adminId);
}
