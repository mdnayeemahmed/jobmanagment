import 'package:equatable/equatable.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

class SavedJob extends Equatable {
  const SavedJob({required this.jobId, required this.reminderEnabled, this.savedAt, this.job});

  final String jobId;
  final bool reminderEnabled;
  final DateTime? savedAt;

  /// The current job, or null when it is no longer available.
  final Job? job;

  SavedJob copyWith({bool? reminderEnabled}) => SavedJob(
    jobId: jobId,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    savedAt: savedAt,
    job: job,
  );

  @override
  List<Object?> get props => [jobId, reminderEnabled, savedAt, job];
}
