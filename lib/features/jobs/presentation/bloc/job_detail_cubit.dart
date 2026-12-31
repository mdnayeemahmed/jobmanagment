import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/usecases/job_usecases.dart';

part 'job_detail_cubit.freezed.dart';

@freezed
abstract class JobDetailState with _$JobDetailState {
  const factory JobDetailState({
    @Default(ViewStatus.initial) ViewStatus status,
    Job? job,
    @Default(false) bool hasApplied,
    Failure? failure,
  }) = _JobDetailState;
}

class JobDetailCubit extends Cubit<JobDetailState> {
  JobDetailCubit(this._getJob, this._hasApplied) : super(const JobDetailState());
  final GetJobUseCase _getJob;
  final HasAppliedUseCase _hasApplied;

  /// [seekerId] is null for admins, who never apply.
  Future<void> load(String jobId, {String? seekerId}) async {
    emit(state.copyWith(status: ViewStatus.loading, failure: null));
    final job = await _getJob(jobId);
    final applied = seekerId == null ? null : await _hasApplied(seekerId, jobId);
    if (isClosed) return;
    job.fold(
      (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
      (j) => emit(
        JobDetailState(
          status: ViewStatus.success,
          job: j,
          hasApplied: applied?.getOrElse(() => false) ?? false,
        ),
      ),
    );
  }

  void markApplied() => emit(state.copyWith(hasApplied: true));
}
