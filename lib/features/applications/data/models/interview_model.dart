import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';

class InterviewModel {
  const InterviewModel(this._interview);
  final Interview _interview;

  factory InterviewModel.fromMap(Map<String, dynamic> map) => InterviewModel(
    Interview(
      applicationId: map['applicationId'] as String? ?? '',
      jobTitle: map['jobTitle'] as String? ?? '',
      company: map['company'] as String? ?? '',
      scheduledAt: utcDate(map['scheduledAt']) ?? DateTime.utc(1970),
      location: map['location'] as String? ?? '',
      meetingLink: map['meetingLink'] as String? ?? '',
      instructions: map['instructions'] as String? ?? '',
      status: map['status'] == 'scheduled' ? InterviewStatus.scheduled : InterviewStatus.cancelled,
    ),
  );

  Map<String, dynamic> toMap() => {
    'applicationId': _interview.applicationId,
    'jobTitle': _interview.jobTitle,
    'company': _interview.company,
    'scheduledAt': Timestamp.fromDate(_interview.scheduledAt),
    'location': _interview.location,
    'meetingLink': _interview.meetingLink,
    'instructions': _interview.instructions,
    'status': _interview.status.name,
  };

  Interview toEntity() => _interview;
}
