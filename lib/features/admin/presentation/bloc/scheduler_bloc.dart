import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';

part 'scheduler_bloc.freezed.dart';
part 'scheduler_event.dart';
part 'scheduler_state.dart';

/// Interview scheduling by the posting admin. The applicant's own reminders are
/// handled on their device by NotificationBloc.
class SchedulerBloc extends Bloc<SchedulerEvent, SchedulerState> {
  SchedulerBloc({required ScheduleInterviewUseCase schedule, required CancelInterviewUseCase cancel})
    : super(const SchedulerState()) {
    on<SchedulerEvent>((event, emit) async {
      emit(const SchedulerState(status: ViewStatus.loading));
      final result = switch (event) {
        SchedulerScheduleRequested(:final application, :final interview) => await schedule(
          application,
          interview,
        ),
        SchedulerCancelRequested(:final application) => await cancel(application),
      };
      result.fold(
        (f) => emit(SchedulerState(status: ViewStatus.failure, failure: f)),
        (_) => emit(const SchedulerState(status: ViewStatus.success)),
      );
    }, transformer: droppable());
  }
}
