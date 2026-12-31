part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.loadRequested(AppUser user) = ProfileLoadRequested;
  const factory ProfileEvent.saveRequested(UserProfile profile) = ProfileSaveRequested;
  const factory ProfileEvent.photoChangeRequested() = ProfilePhotoChangeRequested;
  const factory ProfileEvent.cleared() = ProfileCleared;
}
