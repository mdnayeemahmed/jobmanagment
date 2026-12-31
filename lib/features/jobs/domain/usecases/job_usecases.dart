import 'package:dartz/dartz.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';
import 'package:jobmanagment/features/jobs/domain/repositories/job_repository.dart';

class GetPublishedJobsUseCase {
  const GetPublishedJobsUseCase(this._repository);
  final JobRepository _repository;
  ResultFuture<PageResult<Job>> call(JobFilter filter, {Object? cursor}) =>
      _repository.getPublishedJobs(filter, cursor: cursor);
}

class GetAdminJobsUseCase {
  const GetAdminJobsUseCase(this._repository);
  final JobRepository _repository;
  ResultFuture<PageResult<Job>> call(String adminId, {JobStatus? status, Object? cursor}) =>
      _repository.getAdminJobs(adminId, status: status, cursor: cursor);
}

class GetJobUseCase {
  const GetJobUseCase(this._repository);
  final JobRepository _repository;
  ResultFuture<Job> call(String id) => _repository.getJob(id);
}

class SaveJobUseCase {
  const SaveJobUseCase(this._repository, {this.now = DateTime.now});
  final JobRepository _repository;
  final DateTime Function() now;

  ResultFuture<String> call(Job job) async {
    final texts = [job.title, job.company, job.description, job.location];
    if (texts.any((t) => t.trim().isEmpty) ||
        job.vacancies < 1 ||
        job.salaryMin < 0 ||
        job.salaryMax < job.salaryMin) {
      return const Left(ValidationFailure(FailureCode.invalidInput));
    }
    if (!job.deadline.isAfter(job.openingDate)) {
      return const Left(ValidationFailure(FailureCode.deadlineBeforeOpening));
    }
    if (job.status == JobStatus.published && job.isExpired(now())) {
      return const Left(ValidationFailure(FailureCode.deadlineInPast));
    }
    return _repository.saveJob(job);
  }
}

class ChangeJobStatusUseCase {
  const ChangeJobStatusUseCase(this._repository, {this.now = DateTime.now});
  final JobRepository _repository;
  final DateTime Function() now;

  ResultFuture<void> call(Job job, JobStatus status) async {
    if (status == JobStatus.published && job.isExpired(now())) {
      return const Left(ValidationFailure(FailureCode.deadlineInPast));
    }
    return _repository.changeStatus(job.id, status);
  }
}
