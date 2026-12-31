import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/authentication/domain/repositories/auth_repository.dart';

class WatchUserUseCase {
  const WatchUserUseCase(this._repository);
  final AuthRepository _repository;
  Stream<AppUser?> call() => _repository.watchUser();
}

class SignInUseCase {
  const SignInUseCase(this._repository);
  final AuthRepository _repository;
  ResultFuture<AppUser> call({required String email, required String password}) =>
      _repository.signIn(email: email.trim(), password: password);
}

class SignUpUseCase {
  const SignUpUseCase(this._repository);
  final AuthRepository _repository;
  ResultFuture<AppUser> call({required String name, required String email, required String password}) =>
      _repository.signUp(name: name.trim(), email: email.trim(), password: password);
}

class SendEmailVerificationUseCase {
  const SendEmailVerificationUseCase(this._repository);
  final AuthRepository _repository;
  ResultFuture<void> call() => _repository.sendEmailVerification();
}

class RefreshUserUseCase {
  const RefreshUserUseCase(this._repository);
  final AuthRepository _repository;
  ResultFuture<AppUser?> call() => _repository.refreshUser();
}

class SendPasswordResetUseCase {
  const SendPasswordResetUseCase(this._repository);
  final AuthRepository _repository;
  ResultFuture<void> call(String email) => _repository.sendPasswordReset(email.trim());
}

class SignOutUseCase {
  const SignOutUseCase(this._repository);
  final AuthRepository _repository;
  ResultFuture<void> call() => _repository.signOut();
}
