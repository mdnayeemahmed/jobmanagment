import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';
import 'package:jobmanagment/features/jobs/domain/usecases/job_usecases.dart';

part 'job_bloc.freezed.dart';
part 'job_event.dart';
part 'job_state.dart';

class JobBloc extends Bloc<JobEvent, JobState> {
  JobBloc({
    required this._getPublishedJobs,
    required this._getAdminJobs,
    required SaveJobUseCase saveJob,
    required ChangeJobStatusUseCase changeStatus,
  }) : super(const JobState()) {
    on<JobLoadRequested>((event, emit) => _loadFirst(emit, state.copyWith(adminId: event.adminId)));
    on<JobRefreshRequested>((_, emit) => _loadFirst(emit, state));
    on<JobFilterChanged>((event, emit) => _loadFirst(emit, state.copyWith(filter: event.filter)));
    on<JobStatusFilterChanged>((event, emit) => _loadFirst(emit, state.copyWith(statusFilter: event.status)));
    on<JobNextPageRequested>(_onNextPage, transformer: droppable());
    on<JobSaveRequested>(
      (event, emit) => _act(emit, () async => (await saveJob(event.job)).map((_) {})),
      transformer: droppable(),
    );
    on<JobStatusChangeRequested>(
      (event, emit) => _act(emit, () => changeStatus(event.job, event.status)),
      transformer: droppable(),
    );
  }

  final GetPublishedJobsUseCase _getPublishedJobs;
  final GetAdminJobsUseCase _getAdminJobs;

  /// Bumped by each new first page, so answers to older requests are ignored.
  int _generation = 0;

  ResultFuture<PageResult<Job>> _fetch(JobState s, Object? cursor) => s.adminId == null
      ? _getPublishedJobs(s.filter, cursor: cursor)
      : _getAdminJobs(s.adminId!, status: s.statusFilter, cursor: cursor);

  Future<void> _loadFirst(Emitter<JobState> emit, JobState from) async {
    final generation = ++_generation;
    emit(from.copyWith(status: ViewStatus.loading, failure: null, loadingMore: false));
    final result = await _fetch(from, null);
    if (generation != _generation) return;
    result.fold(
      (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
      (page) => emit(
        state.copyWith(
          status: page.items.isEmpty ? ViewStatus.empty : ViewStatus.success,
          jobs: page.items,
          cursor: page.cursor,
          hasMore: page.hasMore,
        ),
      ),
    );
  }

  Future<void> _onNextPage(JobNextPageRequested event, Emitter<JobState> emit) async {
    if (!state.hasMore || state.status == ViewStatus.loading) return;
    final generation = _generation;
    emit(state.copyWith(loadingMore: true, failure: null));
    final result = await _fetch(state, state.cursor);
    if (generation != _generation) return;
    result.fold(
      (f) => emit(state.copyWith(loadingMore: false, failure: f)),
      (page) => emit(
        state.copyWith(
          loadingMore: false,
          jobs: [...state.jobs, ...page.items],
          cursor: page.cursor,
          hasMore: page.hasMore,
        ),
      ),
    );
  }

  Future<void> _act(Emitter<JobState> emit, ResultFuture<void> Function() run) async {
    emit(state.copyWith(actionStatus: ViewStatus.loading, actionFailure: null));
    final result = await run();
    result.fold((f) => emit(state.copyWith(actionStatus: ViewStatus.failure, actionFailure: f)), (_) {
      emit(state.copyWith(actionStatus: ViewStatus.success));
      add(const JobEvent.refreshRequested());
    });
  }
}
