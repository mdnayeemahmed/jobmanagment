import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';
import 'package:jobmanagment/features/notifications/domain/usecases/notification_usecases.dart';

part 'notification_bloc.freezed.dart';
part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc({
    required this._initialize,
    required this._schedule,
    required this._cancelJob,
    required this._cancelAll,
    required this._getPending,
    required this._settings,
    required this._permission,
  }) : super(const NotificationState()) {
    // Strictly one at a time, so a sync can never finish after a sign-out and
    // bring back reminders that were just cancelled.
    on<NotificationEvent>(_onEvent, transformer: sequential());
  }

  final InitializeNotificationsUseCase _initialize;
  final ScheduleNotificationUseCase _schedule;
  final CancelJobRemindersUseCase _cancelJob;
  final CancelAllRemindersUseCase _cancelAll;
  final GetPendingRemindersUseCase _getPending;
  final ReminderSettingsUseCase _settings;
  final ReminderPermissionUseCase _permission;
  StreamSubscription<ReminderTap>? _taps;

  Future<void> _onEvent(NotificationEvent event, Emitter<NotificationState> emit) async {
    final uid = state.uid;
    switch (event) {
      case NotificationInitialized():
        _taps ??= _initialize.taps.listen((tap) => add(NotificationEvent.tapped(tap)));
        (await _initialize()).fold(
          (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
          (tap) => emit(state.copyWith(tap: tap ?? state.tap)),
        );

      case NotificationSessionStarted(:final uid):
        final settings = (await _settings.load(uid)).getOrElse(() => const ReminderSettings());
        emit(state.copyWith(uid: uid, settings: settings));
        await _sync(emit, uid);

      case NotificationSessionEnded():
        await _cancelAll();
        // Keep a tap that arrived before the session was known.
        emit(NotificationState(tap: uid == null ? state.tap : null));

      case NotificationSyncRequested():
        if (uid != null) await _sync(emit, uid);

      case NotificationJobRemindersCancelled(:final jobId):
        if (uid == null) return;
        await _cancelJob(uid, jobId);
        await _refreshDevice(emit);

      case NotificationEnabledChanged(:final enabled):
        if (uid == null) return;
        if (enabled) {
          final permission = (await _permission.request()).getOrElse(() => state.permission);
          if (!permission.granted) {
            return emit(
              state.copyWith(
                permission: permission,
                failure: const PermissionFailure(FailureCode.notificationsDenied),
              ),
            );
          }
        }
        await _saveSettings(emit, uid, state.settings.withEnabled(enabled));

      case NotificationKindChanged(:final kind, :final enabled):
        if (uid != null) await _saveSettings(emit, uid, state.settings.withKind(kind, on: enabled));

      case NotificationExactAlarmsRequested():
        await _permission.requestExact();
        if (uid != null) await _sync(emit, uid);

      case NotificationSystemSettingsRequested():
        await _permission.openSettings();

      case NotificationTapped(:final tap):
        emit(state.copyWith(tap: tap));

      case NotificationTapHandled():
        emit(state.copyWith(tap: null));
    }
  }

  Future<void> _saveSettings(Emitter<NotificationState> emit, String uid, ReminderSettings settings) async {
    final failure = (await _settings.save(uid, settings)).fold<Failure?>((f) => f, (_) => null);
    if (failure != null) return emit(state.copyWith(failure: failure));
    emit(state.copyWith(settings: settings));
    await _sync(emit, uid);
  }

  Future<void> _sync(Emitter<NotificationState> emit, String uid) async {
    emit(state.copyWith(status: ViewStatus.loading, failure: null));
    final failure = (await _schedule(uid)).fold<Failure?>((f) => f, (_) => null);
    await _refreshDevice(emit, failure);
  }

  Future<void> _refreshDevice(Emitter<NotificationState> emit, [Failure? failure]) async {
    final permission = (await _permission.check()).getOrElse(() => state.permission);
    final pending = (await _getPending()).getOrElse(() => state.pending);
    emit(
      state.copyWith(
        status: failure != null
            ? ViewStatus.failure
            : (pending.isEmpty ? ViewStatus.empty : ViewStatus.success),
        permission: permission,
        pending: pending,
        failure: failure,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _taps?.cancel();
    return super.close();
  }
}
