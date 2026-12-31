import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/authentication/domain/repositories/auth_repository.dart';
import 'package:jobmanagment/features/profile/data/datasources/profile_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._profiles);
  final AuthRemoteDataSource _remote;
  final ProfileRemoteDataSource _profiles;

  @override
  Stream<AppUser?> watchUser() => _remote.watchUser().map((m) => m?.toEntity());

  @override
  ResultFuture<AppUser> signIn({required String email, required String password}) =>
      guard(() async => (await _remote.signIn(email, password)).toEntity());

  @override
  ResultFuture<AppUser> signUp({required String name, required String email, required String password}) =>
      guard(() async {
        final user = await _remote.signUp(name, email, password);
        await _profiles.ensureProfile(uid: user.uid, email: user.email, name: name);
        await _remote.sendEmailVerification();
        return user.toEntity();
      });

  @override
  ResultFuture<void> sendEmailVerification() => guard(_remote.sendEmailVerification);

  @override
  ResultFuture<AppUser?> refreshUser() => guard(() async => (await _remote.refreshUser())?.toEntity());

  @override
  ResultFuture<void> sendPasswordReset(String email) => guard(() => _remote.sendPasswordReset(email));

  @override
  ResultFuture<void> signOut() => guard(_remote.signOut);
}
