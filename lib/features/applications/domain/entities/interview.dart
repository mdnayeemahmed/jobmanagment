import 'package:equatable/equatable.dart';

enum InterviewStatus { scheduled, cancelled }

class Interview extends Equatable {
  const Interview({
    required this.applicationId,
    required this.jobTitle,
    required this.company,
    required this.scheduledAt,
    this.location = '',
    this.meetingLink = '',
    this.instructions = '',
    this.status = InterviewStatus.scheduled,
  });

  /// Also the interview's own id: an application has one current interview.
  final String applicationId;
  final String jobTitle;
  final String company;
  final DateTime scheduledAt;
  final String location;
  final String meetingLink;
  final String instructions;
  final InterviewStatus status;

  bool get isActive => status == InterviewStatus.scheduled;

  @override
  List<Object?> get props => [
    applicationId,
    jobTitle,
    company,
    scheduledAt,
    location,
    meetingLink,
    instructions,
    status,
  ];
}
