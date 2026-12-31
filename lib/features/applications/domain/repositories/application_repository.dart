import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

abstract class ApplicationRepository {
  /// Freezes the CV and creates the application. Fails with `alreadyApplied` or
  /// `jobClosed` when the server state no longer allows it.
  ResultFuture<JobApplication> submit({
    required Job job,
    required String uid,
    required ApplicantSnapshot applicant,
    required Cv cv,
    required String coverLetter,
  });
  ResultFuture<PageResult<JobApplication>> getMyApplications(String uid, {Object? cursor});
  ResultFuture<PageResult<JobApplication>> getApplicants(
    String adminId, {
    String? jobId,
    ApplicationStatus? status,
    Object? cursor,
  });
  ResultFuture<JobApplication> getApplication(String id);

  /// Which of [jobIds] this user has already applied to.
  ResultFuture<Set<String>> getAppliedJobIds(String uid, Iterable<String> jobIds);
  ResultFuture<void> updateStatus(JobApplication application, ApplicationStatus status);

  ResultFuture<Interview?> getInterview(String applicationId);
  ResultFuture<List<Interview>> getMyInterviews(String uid);
  ResultFuture<void> scheduleInterview(JobApplication application, Interview interview);
  ResultFuture<void> cancelInterview(JobApplication application);
}
