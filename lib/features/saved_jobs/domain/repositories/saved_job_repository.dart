import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';

abstract class SavedJobRepository {
  ResultFuture<List<SavedJob>> getSavedJobs(String uid);
  ResultFuture<void> saveJob(String uid, String jobId);
  ResultFuture<void> removeJob(String uid, String jobId);
  ResultFuture<void> setReminder(String uid, String jobId, {required bool enabled});
}
