part of 'profile_bloc.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(ViewStatus.initial) ViewStatus status,
    UserProfile? profile,
    @Default(false) bool saving,
    @Default(false) bool saved,
    Failure? failure,
  }) = _ProfileState;
}
