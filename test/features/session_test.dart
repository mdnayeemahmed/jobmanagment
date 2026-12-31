import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/authentication/domain/usecases/auth_usecases.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/authentication/presentation/pages/login_page.dart';
import 'package:jobmanagment/features/authentication/presentation/pages/register_page.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:jobmanagment/features/saved_jobs/domain/usecases/saved_job_usecases.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/bloc/saved_job_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

void main() {
  late MockAuthRepository auth;
  setUp(() {
    auth = MockAuthRepository();
    when(auth.watchUser).thenAnswer((_) => Stream.value(null));
  });

  AuthBloc build() => AuthBloc(
    watchUser: WatchUserUseCase(auth),
    signIn: SignInUseCase(auth),
    signUp: SignUpUseCase(auth),
    sendVerification: SendEmailVerificationUseCase(auth),
    refreshUser: RefreshUserUseCase(auth),
    sendPasswordReset: SendPasswordResetUseCase(auth),
    signOut: SignOutUseCase(auth),
  );
  void answerSignIn(Either<Failure, Never>? failure) => when(
    () => auth.signIn(
      email: any(named: 'email'),
      password: any(named: 'password'),
    ),
  ).thenAnswer((_) async => failure ?? const Right(seeker));

  group('AuthBloc', () {
    blocTest<AuthBloc, AuthState>(
      'resolves the saved session',
      build: build,
      act: (b) => b.add(const AuthEvent.started()),
      expect: () => const [AuthState(status: ViewStatus.success)],
    );
    blocTest<AuthBloc, AuthState>(
      'signs in',
      setUp: () => answerSignIn(null),
      build: build,
      act: (b) => b.add(const AuthEvent.signInRequested(' u1@example.com ', 'pw')),
      expect: () => const [
        AuthState(status: ViewStatus.loading),
        AuthState(status: ViewStatus.success, user: seeker),
      ],
      verify: (_) => verify(() => auth.signIn(email: 'u1@example.com', password: 'pw')).called(1),
    );
    blocTest<AuthBloc, AuthState>(
      'reports wrong credentials',
      setUp: () => answerSignIn(const Left(AuthFailure(FailureCode.invalidCredentials))),
      build: build,
      act: (b) => b.add(const AuthEvent.signInRequested('a@b.co', 'x')),
      verify: (b) {
        expect(b.state.status, ViewStatus.failure);
        expect(b.state.user, isNull);
      },
    );
    blocTest<AuthBloc, AuthState>(
      'sends a password reset',
      setUp: () => when(() => auth.sendPasswordReset(any())).thenAnswer((_) async => const Right(null)),
      build: build,
      act: (b) => b.add(const AuthEvent.passwordResetRequested('a@b.co')),
      verify: (b) => expect(b.state.notice, AuthNotice.resetSent),
    );
    blocTest<AuthBloc, AuthState>(
      'says when the email is still not verified',
      setUp: () => when(auth.refreshUser).thenAnswer((_) async => const Right(unverified)),
      build: build,
      act: (b) => b.add(const AuthEvent.refreshRequested()),
      verify: (b) => expect(b.state.notice, AuthNotice.stillUnverified),
    );
  });

  group('auth pages', () {
    Future<void> open(WidgetTester tester, Widget page) =>
        tester.pumpWidget(wrap(BlocProvider(create: (_) => build(), child: page)));

    testWidgets('login validates before calling the server', (tester) async {
      await open(tester, const LoginPage());
      await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
      await tester.pump();
      expect(find.text('This field is required.'), findsNWidgets(2));

      await tester.enterText(find.byType(TextFormField).first, 'not-an-email');
      await tester.pump();
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      verifyNever(
        () => auth.signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      );
    });

    testWidgets('login shows a server error', (tester) async {
      answerSignIn(const Left(AuthFailure(FailureCode.invalidCredentials)));
      await open(tester, const LoginPage());
      await tester.enterText(find.byType(TextFormField).first, 'a@b.co');
      await tester.enterText(find.byType(TextFormField).last, 'secret');
      await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
      await tester.pumpAndSettle();
      expect(find.text('The email or password is incorrect.'), findsOneWidget);
    });

    testWidgets('registration checks password length and match', (tester) async {
      await open(tester, const RegisterPage());
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(2), 'short');
      await tester.enterText(fields.at(3), 'other');
      await tester.pump();
      expect(find.text('Use at least 8 characters.'), findsOneWidget);
      expect(find.text('The passwords do not match.'), findsOneWidget);
    });
  });

  group('SavedJobBloc', () {
    late MockSavedJobRepository repository;
    setUp(() {
      repository = MockSavedJobRepository();
      when(() => repository.getSavedJobs(any())).thenAnswer((_) async => const Right([]));
      when(() => repository.saveJob(any(), any())).thenAnswer((_) async => const Right(null));
      when(() => repository.removeJob(any(), any())).thenAnswer((_) async => const Right(null));
    });
    SavedJobBloc build() => SavedJobBloc(
      getSavedJobs: GetSavedJobsUseCase(repository),
      saveBookmark: SaveBookmarkUseCase(repository),
      removeBookmark: RemoveBookmarkUseCase(repository),
      setReminder: SetJobReminderUseCase(repository),
    );

    blocTest<SavedJobBloc, SavedJobState>(
      'two quick taps save and then remove',
      build: build,
      act: (b) => b
        ..add(const SavedJobEvent.loadRequested('u1'))
        ..add(SavedJobEvent.toggled(makeJob()))
        ..add(SavedJobEvent.toggled(makeJob())),
      wait: const Duration(milliseconds: 10),
      verify: (b) {
        verifyInOrder([() => repository.saveJob('u1', 'j1'), () => repository.removeJob('u1', 'j1')]);
        expect(b.state.items, isEmpty);
        expect(b.state.change, SavedJobChange.removed);
      },
    );
    blocTest<SavedJobBloc, SavedJobState>(
      'a failed save leaves the job unsaved',
      setUp: () =>
          when(() => repository.saveJob(any(), any())).thenAnswer((_) async => const Left(NetworkFailure())),
      build: build,
      act: (b) => b
        ..add(const SavedJobEvent.loadRequested('u1'))
        ..add(SavedJobEvent.toggled(makeJob())),
      wait: const Duration(milliseconds: 10),
      verify: (b) {
        expect(b.state.isSaved('j1'), isFalse);
        expect(b.state.failure, const NetworkFailure());
      },
    );
  });

  test('profile completion counts the filled-in parts', () {
    const empty = UserProfile(uid: 'u', name: 'Sam', email: 'e');
    expect(empty.completion, closeTo(1 / 7, 0.001));
    final full = empty.copyWith(
      phone: '1',
      photoUrl: 'x',
      skills: ['a'],
      qualifications: ['b'],
      experience: ['c'],
      certifications: ['d'],
    );
    expect(full.completion, 1);
  });
}
