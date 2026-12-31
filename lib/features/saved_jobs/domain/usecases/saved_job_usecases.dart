import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';
import 'package:jobmanagment/features/saved_jobs/domain/repositories/saved_job_repository.dart';

class GetSavedJobsUseCase {
  const GetSavedJobsUseCase(this._repository);
  final SavedJobRepository _repository;
  ResultFuture<List<SavedJob>> call(String uid) => _repository.getSavedJobs(uid);
}

class SaveBookmarkUseCase {
  const SaveBookmarkUseCase(this._repository);
  final SavedJobRepository _repository;
  ResultFuture<void> call(String uid, String jobId) => _repository.saveJob(uid, jobId);
}

class RemoveBookmarkUseCase {
  const RemoveBookmarkUseCase(this._repository);
  final SavedJobRepository _repository;
  ResultFuture<void> call(String uid, String jobId) => _repository.removeJob(uid, jobId);
}

class SetJobReminderUseCase {
  const SetJobReminderUseCase(this._repository);
  final SavedJobRepository _repository;
  ResultFuture<void> call(String uid, String jobId, {required bool enabled}) =>
      _repository.setReminder(uid, jobId, enabled: enabled);
}
