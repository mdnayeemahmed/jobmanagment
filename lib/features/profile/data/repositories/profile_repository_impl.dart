import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:jobmanagment/features/profile/data/models/user_profile_model.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:jobmanagment/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote);
  final ProfileRemoteDataSource _remote;

  @override
  ResultFuture<UserProfile> getProfile(AppUser user) => guard(() async {
    var model = await _remote.getProfile(user.uid);
    if (model == null) {
      await _remote.ensureProfile(uid: user.uid, email: user.email, name: '');
      model = await _remote.getProfile(user.uid);
    }
    if (model == null) throw const NotFoundFailure();
    return model.toEntity();
  });

  @override
  ResultFuture<void> updateProfile(UserProfile profile) =>
      guard(() => _remote.updateProfile(profile.uid, UserProfileModel(profile)));

  @override
  ResultFuture<String?> pickPhoto() => guard(_remote.pickPhoto);
}
