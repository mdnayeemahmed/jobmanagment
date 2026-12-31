part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = AuthStarted;
  const factory AuthEvent.signInRequested(String email, String password) = AuthSignInRequested;
  const factory AuthEvent.signUpRequested(String name, String email, String password) = AuthSignUpRequested;
  const factory AuthEvent.verificationEmailRequested() = AuthVerificationEmailRequested;
  const factory AuthEvent.refreshRequested() = AuthRefreshRequested;
  const factory AuthEvent.passwordResetRequested(String email) = AuthPasswordResetRequested;
  const factory AuthEvent.signOutRequested() = AuthSignOutRequested;
  const factory AuthEvent.userChanged(AppUser? user) = AuthUserChanged;
}
