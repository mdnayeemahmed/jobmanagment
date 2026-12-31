part of 'auth_bloc.dart';

enum AuthNotice { verificationSent, resetSent, stillUnverified }

@freezed
abstract class AuthState with _$AuthState {
  const AuthState._();

  /// [ViewStatus.initial] lasts until the saved session has been checked.
  const factory AuthState({
    @Default(ViewStatus.initial) ViewStatus status,
    AppUser? user,
    Failure? failure,
    AuthNotice? notice,
  }) = _AuthState;

  bool get isKnown => status != ViewStatus.initial;
  bool get isBusy => status == ViewStatus.loading;
}
