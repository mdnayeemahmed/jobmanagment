import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';
import 'package:jobmanagment/features/profile/data/models/user_profile_model.dart';

class JobApplicationModel {
  const JobApplicationModel(this._application);
  final JobApplication _application;

  factory JobApplicationModel.fromMap(String id, Map<String, dynamic> map) {
    final applicant = Map<String, dynamic>.from(map['applicant'] as Map? ?? const {});
    return JobApplicationModel(
      JobApplication(
        id: id,
        jobId: map['jobId'] as String? ?? '',
        userId: map['userId'] as String? ?? '',
        postedBy: map['postedBy'] as String? ?? '',
        jobTitle: map['jobTitle'] as String? ?? '',
        company: map['company'] as String? ?? '',
        applicant: ApplicantSnapshot(
          name: applicant['name'] as String? ?? '',
          email: applicant['email'] as String? ?? '',
          phone: applicant['phone'] as String? ?? '',
          qualifications: stringList(applicant['qualifications']),
          skills: stringList(applicant['skills']),
          experience: stringList(applicant['experience']),
          certifications: stringList(applicant['certifications']),
        ),
        coverLetter: map['coverLetter'] as String? ?? '',
        cvPath: map['cvPath'] as String? ?? '',
        cvFileName: map['cvFileName'] as String? ?? '',
        cvVersion: (map['cvVersion'] as num? ?? 1).toInt(),
        status: ApplicationStatus.values.firstWhere(
          (s) => s.code == map['status'],
          orElse: () => ApplicationStatus.submitted,
        ),
        appliedAt: utcDate(map['appliedAt']),
      ),
    );
  }

  Map<String, dynamic> toMap() => {
    'jobId': _application.jobId,
    'userId': _application.userId,
    'postedBy': _application.postedBy,
    'jobTitle': _application.jobTitle,
    'company': _application.company,
    'applicant': {
      'name': _application.applicant.name,
      'email': _application.applicant.email,
      'phone': _application.applicant.phone,
      'qualifications': _application.applicant.qualifications,
      'skills': _application.applicant.skills,
      'experience': _application.applicant.experience,
      'certifications': _application.applicant.certifications,
    },
    'coverLetter': _application.coverLetter,
    'cvPath': _application.cvPath,
    'cvFileName': _application.cvFileName,
    'cvVersion': _application.cvVersion,
    'status': _application.status.code,
  };

  JobApplication toEntity() => _application;
}
