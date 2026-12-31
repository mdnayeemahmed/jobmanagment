import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/jobs/data/datasources/job_remote_datasource.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';
import 'package:jobmanagment/features/jobs/domain/repositories/job_repository.dart';

class JobRepositoryImpl implements JobRepository {
  const JobRepositoryImpl(this._remote);
  final JobRemoteDataSource _remote;

  PageResult<Job> _toEntities(PageResult<JobModel> page) => PageResult(
    items: page.items.map((m) => m.toEntity()).toList(),
    cursor: page.cursor,
    hasMore: page.hasMore,
  );

  @override
  ResultFuture<PageResult<Job>> getPublishedJobs(JobFilter filter, {Object? cursor}) =>
      guard(() async => _toEntities(await _remote.getPublishedJobs(filter, cursor: cursor)));

  @override
  ResultFuture<PageResult<Job>> getAdminJobs(String adminId, {JobStatus? status, Object? cursor}) =>
      guard(() async => _toEntities(await _remote.getAdminJobs(adminId, status: status, cursor: cursor)));

  @override
  ResultFuture<Job> getJob(String id) => guard(() async => (await _remote.getJob(id)).toEntity());

  @override
  ResultFuture<String> saveJob(Job job) => guard(() => _remote.saveJob(JobModel(job)));

  @override
  ResultFuture<void> changeStatus(String jobId, JobStatus status) =>
      guard(() => _remote.changeStatus(jobId, status));
}
