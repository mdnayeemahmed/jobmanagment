import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/jobs/data/datasources/job_remote_datasource.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/saved_jobs/data/datasources/saved_job_remote_datasource.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';
import 'package:jobmanagment/features/saved_jobs/domain/repositories/saved_job_repository.dart';

class SavedJobRepositoryImpl implements SavedJobRepository {
  const SavedJobRepositoryImpl(this._remote, this._jobs);
  final SavedJobRemoteDataSource _remote;
  final JobRemoteDataSource _jobs;

  @override
  ResultFuture<List<SavedJob>> getSavedJobs(String uid) => guard(() async {
    final saved = await _remote.getSavedJobs(uid);
    return Future.wait(saved.map((s) async => s.toEntity(await _jobOrNull(s.jobId))));
  });

  /// A withdrawn job counts as unavailable; other errors still fail the load, so
  /// a network problem is never mistaken for a removed job.
  Future<Job?> _jobOrNull(String id) async {
    try {
      return (await _jobs.getJob(id)).toEntity();
    } catch (e) {
      final failure = mapFailure(e);
      if (failure is NotFoundFailure || failure is PermissionFailure) return null;
      rethrow;
    }
  }

  @override
  ResultFuture<void> saveJob(String uid, String jobId) => guard(() => _remote.saveJob(uid, jobId));

  @override
  ResultFuture<void> removeJob(String uid, String jobId) => guard(() => _remote.removeJob(uid, jobId));

  @override
  ResultFuture<void> setReminder(String uid, String jobId, {required bool enabled}) =>
      guard(() => _remote.setReminder(uid, jobId, enabled));
}
