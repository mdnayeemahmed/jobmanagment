import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';
import 'package:jobmanagment/features/admin/domain/repositories/admin_repository.dart';

class AdminRepositoryImpl implements AdminRepository {
  const AdminRepositoryImpl(this._remote);
  final AdminRemoteDataSource _remote;

  @override
  ResultFuture<DashboardStats> getStats(String adminId) =>
      guard(() async => (await _remote.getStats(adminId)).toEntity());
}
