import 'package:equatable/equatable.dart';

enum ApplicationStatus {
  submitted('submitted'),
  underReview('under_review'),
  shortlisted('shortlisted'),
  interviewScheduled('interview_scheduled'),
  selected('selected'),
  rejected('rejected');

  const ApplicationStatus(this.code);
  final String code;

  /// Statuses an admin may set by hand. "Interview scheduled" is reached only by
  /// scheduling one, so the status never appears without an interview.
  static List<ApplicationStatus> get manual => values.where((s) => s != interviewScheduled).toList();
}

/// The applicant's details as they were when they applied.
class ApplicantSnapshot extends Equatable {
  const ApplicantSnapshot({
    required this.name,
    required this.email,
    this.phone = '',
    this.qualifications = const [],
    this.skills = const [],
    this.experience = const [],
    this.certifications = const [],
  });

  final String name;
  final String email;
  final String phone;
  final List<String> qualifications;
  final List<String> skills;
  final List<String> experience;
  final List<String> certifications;

  @override
  List<Object?> get props => [name, email, phone, qualifications, skills, experience, certifications];
}

class JobApplication extends Equatable {
  const JobApplication({
    required this.id,
    required this.jobId,
    required this.userId,
    required this.postedBy,
    required this.jobTitle,
    required this.company,
    required this.applicant,
    this.coverLetter = '',
    required this.cvPath,
    required this.cvFileName,
    required this.cvVersion,
    required this.status,
    this.appliedAt,
  });

  final String id;
  final String jobId;
  final String userId;
  final String postedBy;
  final String jobTitle;
  final String company;
  final ApplicantSnapshot applicant;
  final String coverLetter;
  final String cvPath;
  final String cvFileName;
  final int cvVersion;
  final ApplicationStatus status;
  final DateTime? appliedAt;

  /// One application per user and job, by construction.
  static String idFor(String jobId, String uid) => '${jobId}_$uid';

  JobApplication copyWith({ApplicationStatus? status}) => JobApplication(
    id: id,
    jobId: jobId,
    userId: userId,
    postedBy: postedBy,
    jobTitle: jobTitle,
    company: company,
    applicant: applicant,
    coverLetter: coverLetter,
    cvPath: cvPath,
    cvFileName: cvFileName,
    cvVersion: cvVersion,
    status: status ?? this.status,
    appliedAt: appliedAt,
  );

  @override
  List<Object?> get props => [
    id, jobId, userId, postedBy, jobTitle, company, applicant, coverLetter, cvPath, cvFileName, cvVersion,
    status, appliedAt, //
  ];
}
