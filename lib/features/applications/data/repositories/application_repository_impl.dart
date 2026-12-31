import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/applications/data/datasources/application_remote_datasource.dart';
import 'package:jobmanagment/features/applications/data/models/interview_model.dart';
import 'package:jobmanagment/features/applications/data/models/job_application_model.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/repositories/application_repository.dart';
import 'package:jobmanagment/features/cv_management/data/datasources/cv_remote_datasource.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

class ApplicationRepositoryImpl implements ApplicationRepository {
  const ApplicationRepositoryImpl(this._remote, this._cvs);
  final ApplicationRemoteDataSource _remote;
  final CvRemoteDataSource _cvs;

  @override
  ResultFuture<JobApplication> submit({
    required Job job,
    required String uid,
    required ApplicantSnapshot applicant,
    required Cv cv,
    required String coverLetter,
  }) => guard(() async {
    final id = JobApplication.idFor(job.id, uid);
    // Checked before the upload: the frozen CV of an existing application
    // cannot be overwritten, which would surface as a permission error.
    if (await _remote.exists(id)) throw const ValidationFailure(FailureCode.alreadyApplied);
    final cvPath = await _cvs.copyForApplication(cv, id);
    final application = JobApplication(
      id: id,
      jobId: job.id,
      userId: uid,
      postedBy: job.postedBy,
      jobTitle: job.title,
      company: job.company,
      applicant: applicant,
      coverLetter: coverLetter,
      cvPath: cvPath,
      cvFileName: cv.fileName,
      cvVersion: cv.version,
      status: ApplicationStatus.submitted,
      appliedAt: DateTime.now().toUtc(),
    );
    await _remote.create(JobApplicationModel(application));
    return application;
  });

  PageResult<JobApplication> _toEntities(PageResult<JobApplicationModel> page) => PageResult(
    items: page.items.map((m) => m.toEntity()).toList(),
    cursor: page.cursor,
    hasMore: page.hasMore,
  );

  @override
  ResultFuture<PageResult<JobApplication>> getMyApplications(String uid, {Object? cursor}) =>
      guard(() async => _toEntities(await _remote.getMine(uid, cursor: cursor)));

  @override
  ResultFuture<PageResult<JobApplication>> getApplicants(
    String adminId, {
    String? jobId,
    ApplicationStatus? status,
    Object? cursor,
  }) => guard(
    () async => _toEntities(await _remote.getForAdmin(adminId, jobId: jobId, status: status, cursor: cursor)),
  );

  @override
  ResultFuture<JobApplication> getApplication(String id) =>
      guard(() async => (await _remote.getById(id)).toEntity());

  @override
  ResultFuture<Set<String>> getAppliedJobIds(String uid, Iterable<String> jobIds) => guard(() async {
    final checks = await Future.wait(
      jobIds.map((id) async => (id, await _remote.exists(JobApplication.idFor(id, uid)))),
    );
    return {
      for (final (id, applied) in checks)
        if (applied) id,
    };
  });

  @override
  ResultFuture<void> updateStatus(JobApplication application, ApplicationStatus status) =>
      guard(() => _remote.updateStatus(application, status));

  @override
  ResultFuture<Interview?> getInterview(String applicationId) =>
      guard(() async => (await _remote.getInterview(applicationId))?.toEntity());

  @override
  ResultFuture<List<Interview>> getMyInterviews(String uid) =>
      guard(() async => (await _remote.getMyInterviews(uid)).map((m) => m.toEntity()).toList());

  @override
  ResultFuture<void> scheduleInterview(JobApplication application, Interview interview) =>
      guard(() => _remote.scheduleInterview(application, InterviewModel(interview)));

  @override
  ResultFuture<void> cancelInterview(JobApplication application) =>
      guard(() => _remote.cancelInterview(application, ApplicationStatus.shortlisted));
}
