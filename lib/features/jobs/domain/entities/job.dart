import 'package:equatable/equatable.dart';

/// [code] is the stable value stored in the database.
enum JobStatus {
  draft('draft'),
  published('published'),
  closed('closed'),
  archived('archived');

  const JobStatus(this.code);
  final String code;
}

enum JobType {
  fullTime('full_time'),
  partTime('part_time'),
  contract('contract'),
  internship('internship'),
  remote('remote');

  const JobType(this.code);
  final String code;
}

enum JobCategory {
  engineering('engineering'),
  design('design'),
  marketing('marketing'),
  finance('finance'),
  sales('sales'),
  humanResources('human_resources'),
  education('education'),
  healthcare('healthcare'),
  other('other');

  const JobCategory(this.code);
  final String code;
}

/// All dates are UTC; the presentation layer converts them to local time.
class Job extends Equatable {
  const Job({
    this.id = '',
    required this.title,
    required this.company,
    required this.description,
    this.requirements = '',
    this.qualifications = '',
    this.experience = '',
    required this.salaryMin,
    required this.salaryMax,
    required this.location,
    required this.category,
    required this.type,
    required this.vacancies,
    required this.openingDate,
    required this.deadline,
    required this.status,
    required this.postedBy,
    this.createdAt,
  });

  final String id;
  final String title;
  final String company;
  final String description;
  final String requirements;
  final String qualifications;
  final String experience;
  final int salaryMin;
  final int salaryMax;
  final String location;
  final JobCategory category;
  final JobType type;
  final int vacancies;
  final DateTime openingDate;
  final DateTime deadline;
  final JobStatus status;
  final String postedBy;
  final DateTime? createdAt;

  bool isExpired(DateTime now) => !now.isBefore(deadline);

  /// Mirrors the server rule: published, already opened, deadline not reached.
  bool acceptsApplications(DateTime now) =>
      status == JobStatus.published && !now.isBefore(openingDate) && !isExpired(now);

  Job copyWith({String? id, JobStatus? status, DateTime? deadline}) => Job(
    id: id ?? this.id,
    title: title,
    company: company,
    description: description,
    requirements: requirements,
    qualifications: qualifications,
    experience: experience,
    salaryMin: salaryMin,
    salaryMax: salaryMax,
    location: location,
    category: category,
    type: type,
    vacancies: vacancies,
    openingDate: openingDate,
    deadline: deadline ?? this.deadline,
    status: status ?? this.status,
    postedBy: postedBy,
    createdAt: createdAt,
  );

  @override
  List<Object?> get props => [
    id, title, company, description, requirements, qualifications, experience, salaryMin, salaryMax,
    location, category, type, vacancies, openingDate, deadline, status, postedBy, createdAt, //
  ];
}
