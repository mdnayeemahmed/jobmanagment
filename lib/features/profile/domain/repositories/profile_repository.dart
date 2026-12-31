import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';

abstract class ProfileRepository {
  ResultFuture<UserProfile> getProfile(AppUser user);
  ResultFuture<void> updateProfile(UserProfile profile);

  /// Lets the user choose a photo and uploads it. Null when they cancel.
  ResultFuture<String?> pickPhoto();
}
