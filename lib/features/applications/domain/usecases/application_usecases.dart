import 'package:dartz/dartz.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/repositories/application_repository.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/profile/domain/repositories/profile_repository.dart';

class SubmitApplicationUseCase {
  const SubmitApplicationUseCase(this._applications, this._profiles, {this.now = DateTime.now});
  final ApplicationRepository _applications;
  final ProfileRepository _profiles;
  final DateTime Function() now;

  /// These checks give quick feedback; the security rules enforce them again.
  ResultFuture<JobApplication> call({
    required AppUser user,
    required Job job,
    required Cv? cv,
    String coverLetter = '',
  }) async {
    if (!user.emailVerified) return const Left(ValidationFailure(FailureCode.emailNotVerified));
    if (cv == null) return const Left(ValidationFailure(FailureCode.cvRequired));
    if (!job.acceptsApplications(now())) return const Left(ValidationFailure(FailureCode.jobClosed));

    final profile = await _profiles.getProfile(user);
    return profile.fold(
      (f) async => Left(f),
      (p) => _applications.submit(
        job: job,
        uid: user.uid,
        cv: cv,
        coverLetter: coverLetter.trim(),
        applicant: ApplicantSnapshot(
          name: p.name,
          email: user.email,
          phone: p.phone,
          qualifications: p.qualifications,
          skills: p.skills,
          experience: p.experience,
          certifications: p.certifications,
        ),
      ),
    );
  }
}

class GetMyApplicationsUseCase {
  const GetMyApplicationsUseCase(this._repository);
  final ApplicationRepository _repository;
  ResultFuture<PageResult<JobApplication>> call(String uid, {Object? cursor}) =>
      _repository.getMyApplications(uid, cursor: cursor);
}

class GetApplicantsUseCase {
  const GetApplicantsUseCase(this._repository);
  final ApplicationRepository _repository;
  ResultFuture<PageResult<JobApplication>> call(
    String adminId, {
    String? jobId,
    ApplicationStatus? status,
    Object? cursor,
  }) => _repository.getApplicants(adminId, jobId: jobId, status: status, cursor: cursor);
}

/// An application together with its interview, if one was scheduled.
class GetApplicationDetailsUseCase {
  const GetApplicationDetailsUseCase(this._repository);
  final ApplicationRepository _repository;

  ResultFuture<(JobApplication, Interview?)> call(String id) async {
    final application = await _repository.getApplication(id);
    return application.fold(
      (f) async => Left(f),
      (a) async => (await _repository.getInterview(id)).map((i) => (a, i)),
    );
  }
}

class HasAppliedUseCase {
  const HasAppliedUseCase(this._repository);
  final ApplicationRepository _repository;
  ResultFuture<bool> call(String uid, String jobId) async =>
      (await _repository.getAppliedJobIds(uid, [jobId])).map((ids) => ids.contains(jobId));
}

class UpdateApplicationStatusUseCase {
  const UpdateApplicationStatusUseCase(this._repository);
  final ApplicationRepository _repository;

  ResultFuture<void> call(JobApplication application, ApplicationStatus status) async {
    if (!ApplicationStatus.manual.contains(status)) {
      return const Left(ValidationFailure(FailureCode.invalidInput));
    }
    return _repository.updateStatus(application, status);
  }
}

class ScheduleInterviewUseCase {
  const ScheduleInterviewUseCase(this._repository, {this.now = DateTime.now});
  final ApplicationRepository _repository;
  final DateTime Function() now;

  ResultFuture<void> call(JobApplication application, Interview interview) async {
    if (!interview.scheduledAt.isAfter(now())) {
      return const Left(ValidationFailure(FailureCode.interviewInPast));
    }
    final link = interview.meetingLink;
    final uri = Uri.tryParse(link);
    final validLink = uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
    if (interview.location.isEmpty && link.isEmpty) {
      return const Left(ValidationFailure(FailureCode.interviewPlaceRequired));
    }
    if (link.isNotEmpty && !validLink) {
      return const Left(ValidationFailure(FailureCode.invalidInput));
    }
    return _repository.scheduleInterview(application, interview);
  }
}

class CancelInterviewUseCase {
  const CancelInterviewUseCase(this._repository);
  final ApplicationRepository _repository;
  ResultFuture<void> call(JobApplication application) => _repository.cancelInterview(application);
}
