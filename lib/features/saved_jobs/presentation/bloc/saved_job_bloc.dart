import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';
import 'package:jobmanagment/features/saved_jobs/domain/usecases/saved_job_usecases.dart';

part 'saved_job_bloc.freezed.dart';
part 'saved_job_event.dart';
part 'saved_job_state.dart';

class SavedJobBloc extends Bloc<SavedJobEvent, SavedJobState> {
  SavedJobBloc({
    required GetSavedJobsUseCase getSavedJobs,
    required SaveBookmarkUseCase saveBookmark,
    required RemoveBookmarkUseCase removeBookmark,
    required SetJobReminderUseCase setReminder,
  }) : super(const SavedJobState()) {
    // One queue for every event: a quick save-then-remove stays in order.
    on<SavedJobEvent>((event, emit) async {
      switch (event) {
        case SavedJobLoadRequested(:final uid):
          emit(
            (state.uid == uid ? state : SavedJobState(uid: uid)).copyWith(
              status: ViewStatus.loading,
              failure: null,
            ),
          );
          (await getSavedJobs(uid)).fold(
            (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
            (items) => _changed(emit, items, SavedJobChange.loaded),
          );

        case SavedJobToggled(:final job):
          state.isSaved(job.id)
              ? await _remove(emit, removeBookmark, job.id)
              : await _save(emit, saveBookmark, job);

        case SavedJobRemoved(:final jobId):
          await _remove(emit, removeBookmark, jobId);

        case SavedJobReminderChanged(:final jobId, :final enabled):
          final uid = state.uid;
          if (uid == null) return;
          emit(state.copyWith(failure: null));
          (await setReminder(uid, jobId, enabled: enabled)).fold(
            (f) => emit(state.copyWith(failure: f)),
            (_) => _changed(
              emit,
              [for (final s in state.items) s.jobId == jobId ? s.copyWith(reminderEnabled: enabled) : s],
              SavedJobChange.reminder,
              jobId,
            ),
          );

        case SavedJobCleared():
          emit(const SavedJobState());
      }
    }, transformer: sequential());
  }

  Future<void> _save(Emitter<SavedJobState> emit, SaveBookmarkUseCase save, Job job) async {
    final uid = state.uid;
    if (uid == null) return;
    emit(state.copyWith(failure: null));
    (await save(uid, job.id)).fold(
      (f) => emit(state.copyWith(failure: f)),
      (_) => _changed(
        emit,
        [
          SavedJob(jobId: job.id, reminderEnabled: true, savedAt: DateTime.now().toUtc(), job: job),
          ...state.items,
        ],
        SavedJobChange.saved,
        job.id,
      ),
    );
  }

  Future<void> _remove(Emitter<SavedJobState> emit, RemoveBookmarkUseCase remove, String jobId) async {
    final uid = state.uid;
    if (uid == null) return;
    emit(state.copyWith(failure: null));
    (await remove(uid, jobId)).fold(
      (f) => emit(state.copyWith(failure: f)),
      (_) =>
          _changed(emit, state.items.where((s) => s.jobId != jobId).toList(), SavedJobChange.removed, jobId),
    );
  }

  void _changed(Emitter<SavedJobState> emit, List<SavedJob> items, SavedJobChange change, [String? jobId]) =>
      emit(
        state.copyWith(
          status: items.isEmpty ? ViewStatus.empty : ViewStatus.success,
          items: items,
          change: change,
          changedJobId: jobId,
          revision: state.revision + 1,
        ),
      );
}
