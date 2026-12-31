part of 'scheduler_bloc.dart';

@freezed
abstract class SchedulerState with _$SchedulerState {
  const factory SchedulerState({@Default(ViewStatus.initial) ViewStatus status, Failure? failure}) =
      _SchedulerState;
}
