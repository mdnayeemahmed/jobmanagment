import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

class JobModel {
  const JobModel(this._job);
  final Job _job;

  static const maxPrefix = 15;
  static final _separator = RegExp(r'[^\p{L}\p{M}\p{N}+#]+', unicode: true);

  factory JobModel.fromMap(String id, Map<String, dynamic> map) => JobModel(
    Job(
      id: id,
      title: map['title'] as String? ?? '',
      company: map['company'] as String? ?? '',
      description: map['description'] as String? ?? '',
      requirements: map['requirements'] as String? ?? '',
      qualifications: map['qualifications'] as String? ?? '',
      experience: map['experience'] as String? ?? '',
      salaryMin: (map['salaryMin'] as num? ?? 0).toInt(),
      salaryMax: (map['salaryMax'] as num? ?? 0).toInt(),
      location: map['location'] as String? ?? '',
      category: JobCategory.values.firstWhere(
        (c) => c.code == map['category'],
        orElse: () => JobCategory.other,
      ),
      type: JobType.values.firstWhere((t) => t.code == map['jobType'], orElse: () => JobType.fullTime),
      vacancies: (map['vacancies'] as num? ?? 1).toInt(),
      openingDate: utcDate(map['openingDate']) ?? DateTime.utc(1970),
      deadline: utcDate(map['deadline']) ?? DateTime.utc(1970),
      status: JobStatus.values.firstWhere((s) => s.code == map['status'], orElse: () => JobStatus.closed),
      postedBy: map['postedBy'] as String? ?? '',
      createdAt: utcDate(map['createdAt']),
    ),
  );

  Map<String, dynamic> toMap() => {
    'title': _job.title,
    'company': _job.company,
    'description': _job.description,
    'requirements': _job.requirements,
    'qualifications': _job.qualifications,
    'experience': _job.experience,
    'salaryMin': _job.salaryMin,
    'salaryMax': _job.salaryMax,
    'location': _job.location,
    'locationKey': _job.location.toLowerCase(),
    'category': _job.category.code,
    'jobType': _job.type.code,
    'vacancies': _job.vacancies,
    'openingDate': Timestamp.fromDate(_job.openingDate),
    'deadline': Timestamp.fromDate(_job.deadline),
    'status': _job.status.code,
    'keywords': keywordsFor(_job),
  };

  Job toEntity() => _job;

  static List<String> words(String text) =>
      text.toLowerCase().split(_separator).where((w) => w.length > 1).toList();

  /// Word prefixes, so typing "flut" finds "Flutter" with one indexed
  /// `array-contains` query. firebase_tests/seed.js mirrors this.
  static List<String> keywordsFor(Job job) {
    final result = <String>{};
    for (final word in words('${job.title} ${job.company} ${job.category.code} ${job.location}')) {
      for (var n = 2; n <= word.length && n <= maxPrefix; n++) {
        result.add(word.substring(0, n));
      }
    }
    return result.take(300).toList();
  }
}

DateTime? utcDate(Object? value) => value is Timestamp ? value.toDate().toUtc() : null;
