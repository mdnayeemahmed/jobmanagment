import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';

abstract class JobRepository {
  ResultFuture<PageResult<Job>> getPublishedJobs(JobFilter filter, {Object? cursor});
  ResultFuture<PageResult<Job>> getAdminJobs(String adminId, {JobStatus? status, Object? cursor});
  ResultFuture<Job> getJob(String id);

  /// Creates the job when its id is empty, otherwise updates it. Returns the id.
  ResultFuture<String> saveJob(Job job);
  ResultFuture<void> changeStatus(String jobId, JobStatus status);
}
