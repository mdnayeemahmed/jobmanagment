import 'dart:async';

import 'package:dartz/dartz.dart' show Either;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/authentication/domain/usecases/auth_usecases.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required WatchUserUseCase watchUser,
    required SignInUseCase signIn,
    required SignUpUseCase signUp,
    required SendEmailVerificationUseCase sendVerification,
    required RefreshUserUseCase refreshUser,
    required SendPasswordResetUseCase sendPasswordReset,
    required SignOutUseCase signOut,
  }) : super(const AuthState()) {
    on<AuthStarted>((_, _) {
      _subscription ??= watchUser().listen((user) => add(AuthEvent.userChanged(user)));
    });
    on<AuthUserChanged>(
      // Keep a failure or notice that belongs to the same user on screen.
      (event, emit) => emit(
        event.user == state.user && state.isKnown
            ? state.copyWith(status: ViewStatus.success)
            : AuthState(status: ViewStatus.success, user: event.user),
      ),
    );
    on<AuthSignInRequested>((event, emit) async {
      _busy(emit);
      _finish(emit, await signIn(email: event.email, password: event.password));
    });
    on<AuthSignUpRequested>((event, emit) async {
      _busy(emit);
      _finish(emit, await signUp(name: event.name, email: event.email, password: event.password));
    });
    on<AuthVerificationEmailRequested>((_, emit) async {
      _busy(emit);
      _notify(emit, await sendVerification(), AuthNotice.verificationSent);
    });
    on<AuthPasswordResetRequested>((event, emit) async {
      _busy(emit);
      _notify(emit, await sendPasswordReset(event.email), AuthNotice.resetSent);
    });
    on<AuthRefreshRequested>((_, emit) async {
      _busy(emit);
      (await refreshUser()).fold(
        (f) => _fail(emit, f),
        (user) => emit(
          AuthState(
            status: ViewStatus.success,
            user: user,
            notice: user != null && !user.emailVerified ? AuthNotice.stillUnverified : null,
          ),
        ),
      );
    });
    on<AuthSignOutRequested>((_, emit) async {
      (await signOut()).fold((f) => _fail(emit, f), (_) => emit(const AuthState(status: ViewStatus.success)));
    });
  }

  StreamSubscription<AppUser?>? _subscription;

  void _busy(Emitter<AuthState> emit) =>
      emit(state.copyWith(status: ViewStatus.loading, failure: null, notice: null));

  void _fail(Emitter<AuthState> emit, Failure failure) =>
      emit(state.copyWith(status: ViewStatus.failure, failure: failure, notice: null));

  void _finish(Emitter<AuthState> emit, Either<Failure, AppUser> result) =>
      result.fold((f) => _fail(emit, f), (user) => emit(AuthState(status: ViewStatus.success, user: user)));

  void _notify(Emitter<AuthState> emit, Either<Failure, void> result, AuthNotice notice) => result.fold(
    (f) => _fail(emit, f),
    (_) => emit(state.copyWith(status: ViewStatus.success, notice: notice)),
  );

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
