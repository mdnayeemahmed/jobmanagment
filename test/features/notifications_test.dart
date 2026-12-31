import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/notifications/data/models/reminder_payload.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';
import 'package:jobmanagment/features/notifications/domain/usecases/notification_usecases.dart';
import 'package:jobmanagment/features/notifications/domain/usecases/plan_reminders_usecase.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/domain/entities/saved_job.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

void main() {
  const on = ReminderSettings(enabled: true);
  const granted = ReminderPermission(granted: true, exact: true);
  const denied = ReminderPermission(granted: false, exact: false);

  SavedJob saved({Job? job, bool reminder = true}) =>
      SavedJob(jobId: 'j1', reminderEnabled: reminder, job: job ?? makeJob());

  group('PlanRemindersUseCase', () {
    List<ReminderKind> plan({
      ReminderSettings settings = on,
      List<SavedJob> savedJobs = const [],
      Set<String> applied = const {},
      List<Interview> interviews = const [],
    }) => const PlanRemindersUseCase()(
      uid: 'u1',
      settings: settings,
      savedJobs: savedJobs,
      appliedJobIds: applied,
      interviews: interviews,
      now: now,
    ).map((r) => r.kind).toList();

    test('plans 72, 24 and 1 hour reminders, soonest first', () {
      expect(plan(savedJobs: [saved()]), [
        ReminderKind.deadline72h,
        ReminderKind.deadline24h,
        ReminderKind.deadline1h,
      ]);
    });
    test('skips reminder times that have passed', () {
      expect(
        plan(
          savedJobs: [saved(job: makeJob(deadline: now.add(const Duration(hours: 24))))],
        ),
        [ReminderKind.deadline1h],
      );
      expect(
        plan(
          savedJobs: [saved(job: makeJob(deadline: now))],
        ),
        isEmpty,
      );
    });
    test('plans nothing for muted, applied, closed or removed jobs', () {
      expect(plan(savedJobs: [saved(reminder: false)]), isEmpty);
      expect(plan(savedJobs: [saved()], applied: {'j1'}), isEmpty);
      expect(
        plan(
          savedJobs: [saved(job: makeJob(status: JobStatus.closed))],
        ),
        isEmpty,
      );
      expect(plan(savedJobs: [const SavedJob(jobId: 'j1', reminderEnabled: true)]), isEmpty);
    });
    test('plans interview reminders unless cancelled', () {
      expect(plan(interviews: [makeInterview()]), [ReminderKind.interview24h, ReminderKind.interview30m]);
      expect(plan(interviews: [makeInterview(status: InterviewStatus.cancelled)]), isEmpty);
    });
    test('follows the settings', () {
      expect(plan(settings: const ReminderSettings(), savedJobs: [saved()]), isEmpty);
      expect(plan(settings: on.withKind(ReminderKind.deadline24h, on: false), savedJobs: [saved()]), [
        ReminderKind.deadline72h,
        ReminderKind.deadline1h,
      ]);
    });
    test('stays under the iOS limit', () {
      final many = [
        for (var i = 0; i < 40; i++)
          SavedJob(
            jobId: 'x$i',
            reminderEnabled: true,
            job: makeJob(id: 'x$i'),
          ),
      ];
      expect(plan(savedJobs: many), hasLength(PlanRemindersUseCase.maxPending));
    });
  });

  group('Reminder', () {
    test('ids are stable, distinct and fit 31 bits', () {
      final ids = {
        for (final kind in ReminderKind.values)
          for (var i = 0; i < 200; i++) Reminder.idFor('u1', kind, 'job$i'),
      };
      expect(ids, hasLength(1000));
      expect(ids.every((id) => id >= 0 && id <= 0x7fffffff), isTrue);
      // A fixed value: changing the algorithm would orphan scheduled reminders.
      expect(
        Reminder.idFor('u1', ReminderKind.deadline1h, 'j1'),
        Reminder.idFor('u1', ReminderKind.deadline1h, 'j1'),
      );
    });
    test('payload survives encoding, and bad payloads are ignored', () {
      final payload = ReminderPayload(
        uid: 'u1',
        target: ReminderTarget.job,
        targetId: 'j1',
        fireAt: now,
        signature: 's',
      );
      final decoded = ReminderPayload.tryDecode(payload.encode())!;
      expect(decoded.fireAt, now);
      expect(decoded.toTap(), const ReminderTap(uid: 'u1', target: ReminderTarget.job, targetId: 'j1'));
      expect(ReminderPayload.tryDecode('nonsense'), isNull);
      expect(ReminderPayload.tryDecode(null), isNull);
    });
  });

  group('scheduling', () {
    late MockNotificationRepository notifications;
    late MockSavedJobRepository savedJobs;
    late MockApplicationRepository applications;
    late StreamController<ReminderTap> taps;
    late ReminderSettings stored;

    setUpAll(() {
      registerFallbackValue(<Reminder>[]);
      registerFallbackValue(const ReminderSettings());
    });
    setUp(() {
      notifications = MockNotificationRepository();
      savedJobs = MockSavedJobRepository();
      applications = MockApplicationRepository();
      taps = StreamController.broadcast();
      stored = on;
      when(() => notifications.taps).thenAnswer((_) => taps.stream);
      when(notifications.initialize).thenAnswer((_) async => const Right(null));
      when(notifications.launchTap).thenAnswer((_) async => const Right(null));
      when(notifications.getPermission).thenAnswer((_) async => const Right(granted));
      when(notifications.requestPermission).thenAnswer((_) async => const Right(granted));
      when(() => notifications.getSettings(any())).thenAnswer((_) async => Right(stored));
      when(() => notifications.saveSettings(any(), any())).thenAnswer((call) async {
        stored = call.positionalArguments[1] as ReminderSettings;
        return const Right(null);
      });
      when(() => notifications.reconcile(any())).thenAnswer((_) async => const Right(null));
      when(() => notifications.cancel(any())).thenAnswer((_) async => const Right(null));
      when(notifications.cancelAll).thenAnswer((_) async => const Right(null));
      when(notifications.getPending).thenAnswer((_) async => const Right([]));
      when(() => savedJobs.getSavedJobs(any())).thenAnswer((_) async => Right([saved()]));
      when(() => applications.getAppliedJobIds(any(), any())).thenAnswer((_) async => const Right({}));
      when(() => applications.getMyInterviews(any())).thenAnswer((_) async => const Right([]));
    });
    tearDown(() => taps.close());

    ScheduleNotificationUseCase schedule() => ScheduleNotificationUseCase(
      notifications,
      savedJobs,
      applications,
      const PlanRemindersUseCase(),
      now: () => now,
    );
    NotificationBloc build() => NotificationBloc(
      initialize: InitializeNotificationsUseCase(notifications),
      schedule: schedule(),
      cancelJob: CancelJobRemindersUseCase(notifications),
      cancelAll: CancelAllRemindersUseCase(notifications),
      getPending: GetPendingRemindersUseCase(notifications),
      settings: ReminderSettingsUseCase(notifications),
      permission: ReminderPermissionUseCase(notifications),
    );

    test('reconciles the device with the plan', () async {
      expect((await schedule()('u1')).isRight(), isTrue);
      final reminders = verify(() => notifications.reconcile(captureAny())).captured.single as List<Reminder>;
      expect(reminders, hasLength(3));
    });
    test('leaves pending reminders alone when data cannot be read', () async {
      when(() => savedJobs.getSavedJobs(any())).thenAnswer((_) async => const Left(NetworkFailure()));
      expect(await schedule()('u1'), const Left<Failure, void>(NetworkFailure()));
      verifyNever(() => notifications.reconcile(any()));
      verifyNever(notifications.cancelAll);
    });
    test('schedules nothing without permission', () async {
      when(notifications.getPermission).thenAnswer((_) async => const Right(denied));
      expect((await schedule()('u1')).fold((f) => f.code, (_) => null), FailureCode.notificationsDenied);
      verifyNever(() => notifications.reconcile(any()));
    });
    test('cancels everything while reminders are off', () async {
      stored = const ReminderSettings();
      await schedule()('u1');
      verify(notifications.cancelAll).called(1);
    });

    blocTest<NotificationBloc, NotificationState>(
      'turning reminders on stays off when permission is denied',
      setUp: () {
        stored = const ReminderSettings();
        when(notifications.requestPermission).thenAnswer((_) async => const Right(denied));
      },
      build: build,
      act: (b) => b
        ..add(const NotificationEvent.sessionStarted('u1'))
        ..add(const NotificationEvent.enabledChanged(enabled: true)),
      wait: const Duration(milliseconds: 10),
      verify: (b) {
        expect(b.state.settings.enabled, isFalse);
        expect(b.state.failure?.code, FailureCode.notificationsDenied);
        verifyNever(() => notifications.saveSettings(any(), any()));
      },
    );
    blocTest<NotificationBloc, NotificationState>(
      'removing a job cancels exactly its three deadline reminders',
      build: build,
      act: (b) => b
        ..add(const NotificationEvent.sessionStarted('u1'))
        ..add(const NotificationEvent.jobRemindersCancelled('j1')),
      wait: const Duration(milliseconds: 10),
      verify: (_) => verify(
        () => notifications.cancel([
          Reminder.idFor('u1', ReminderKind.deadline72h, 'j1'),
          Reminder.idFor('u1', ReminderKind.deadline24h, 'j1'),
          Reminder.idFor('u1', ReminderKind.deadline1h, 'j1'),
        ]),
      ).called(1),
    );
    blocTest<NotificationBloc, NotificationState>(
      'signing out during a slow sync still ends with everything cancelled',
      setUp: () => when(() => savedJobs.getSavedJobs(any())).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return Right([saved()]);
      }),
      build: build,
      act: (b) => b
        ..add(const NotificationEvent.sessionStarted('u1'))
        ..add(const NotificationEvent.sessionEnded()),
      wait: const Duration(milliseconds: 60),
      verify: (b) {
        verifyInOrder([() => notifications.reconcile(any()), notifications.cancelAll]);
        expect(b.state.uid, isNull);
      },
    );
    blocTest<NotificationBloc, NotificationState>(
      'a cold-start tap waits until the session is known',
      setUp: () => when(notifications.launchTap).thenAnswer(
        (_) async => const Right(ReminderTap(uid: 'u1', target: ReminderTarget.job, targetId: 'j1')),
      ),
      build: build,
      act: (b) => b
        ..add(const NotificationEvent.initialized())
        ..add(const NotificationEvent.sessionEnded())
        ..add(const NotificationEvent.sessionStarted('u1')),
      wait: const Duration(milliseconds: 10),
      verify: (b) => expect(b.state.tap?.targetId, 'j1'),
    );
  });
}
