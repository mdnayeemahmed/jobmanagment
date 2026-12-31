import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> watchUser();
  ResultFuture<AppUser> signIn({required String email, required String password});
  ResultFuture<AppUser> signUp({required String name, required String email, required String password});
  ResultFuture<void> sendEmailVerification();

  /// Re-reads the account, so a newly verified e-mail takes effect.
  ResultFuture<AppUser?> refreshUser();
  ResultFuture<void> sendPasswordReset(String email);
  ResultFuture<void> signOut();
}
