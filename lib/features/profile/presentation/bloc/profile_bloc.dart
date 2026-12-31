import 'package:dartz/dartz.dart' show Either;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:jobmanagment/features/profile/domain/usecases/profile_usecases.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required GetProfileUseCase getProfile,
    required UpdateProfileUseCase updateProfile,
    required ChangePhotoUseCase changePhoto,
  }) : super(const ProfileState()) {
    on<ProfileLoadRequested>((event, emit) async {
      emit(ProfileState(status: ViewStatus.loading, profile: state.profile));
      (await getProfile(event.user)).fold(
        (f) => emit(ProfileState(status: ViewStatus.failure, profile: state.profile, failure: f)),
        (p) => emit(ProfileState(status: ViewStatus.success, profile: p)),
      );
    });
    on<ProfileSaveRequested>((event, emit) => _save(emit, () => updateProfile(event.profile)));
    on<ProfilePhotoChangeRequested>((_, emit) async {
      final profile = state.profile;
      if (profile != null) await _save(emit, () => changePhoto(profile));
    });
    on<ProfileCleared>((_, emit) => emit(const ProfileState()));
  }

  Future<void> _save(Emitter<ProfileState> emit, Future<Either<Failure, UserProfile>> Function() run) async {
    if (state.saving) return;
    final before = state.profile;
    emit(state.copyWith(saving: true, saved: false, failure: null));
    (await run()).fold(
      (f) => emit(state.copyWith(saving: false, failure: f)),
      (p) => emit(state.copyWith(saving: false, saved: p != before, profile: p)),
    );
  }
}
