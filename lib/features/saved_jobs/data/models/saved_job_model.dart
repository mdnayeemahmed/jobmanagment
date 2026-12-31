import 'package:jobmanagment/features/jobs/data/models/job_model.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';

class SavedJobModel {
  const SavedJobModel({required this.jobId, required this.reminderEnabled, this.savedAt});

  final String jobId;
  final bool reminderEnabled;
  final DateTime? savedAt;

  factory SavedJobModel.fromMap(Map<String, dynamic> map) => SavedJobModel(
    jobId: map['jobId'] as String,
    reminderEnabled: map['reminderEnabled'] as bool? ?? false,
    savedAt: utcDate(map['savedAt']),
  );

  SavedJob toEntity(Job? job) =>
      SavedJob(jobId: jobId, reminderEnabled: reminderEnabled, savedAt: savedAt, job: job);
}
