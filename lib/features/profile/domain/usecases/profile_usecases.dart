import 'package:dartz/dartz.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:jobmanagment/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repository);
  final ProfileRepository _repository;
  ResultFuture<UserProfile> call(AppUser user) => _repository.getProfile(user);
}

class UpdateProfileUseCase {
  const UpdateProfileUseCase(this._repository);
  final ProfileRepository _repository;

  ResultFuture<UserProfile> call(UserProfile profile) async {
    if (profile.name.trim().isEmpty) {
      return const Left(ValidationFailure(FailureCode.invalidInput));
    }
    return (await _repository.updateProfile(profile)).map((_) => profile);
  }
}

class ChangePhotoUseCase {
  const ChangePhotoUseCase(this._repository);
  final ProfileRepository _repository;

  /// Returns the profile unchanged when the user cancels the picker.
  ResultFuture<UserProfile> call(UserProfile profile) async {
    final picked = await _repository.pickPhoto();
    return picked.fold((f) async => Left(f), (url) async {
      if (url == null) return Right(profile);
      final updated = profile.copyWith(photoUrl: url);
      return (await _repository.updateProfile(updated)).map((_) => updated);
    });
  }
}
