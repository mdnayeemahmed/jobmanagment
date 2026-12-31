import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:jobmanagment/core/services/shared_prefs.dart';
import 'package:jobmanagment/features/notifications/data/models/reminder_payload.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';
import 'package:jobmanagment/l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

abstract class NotificationLocalDataSource {
  Stream<ReminderTap> get taps;
  Future<void> initialize();
  Future<ReminderTap?> launchTap();
  Future<ReminderPermission> getPermission();
  Future<ReminderPermission> requestPermission();
  Future<ReminderPermission> requestExactAlarms();
  Future<void> openSystemSettings();
  Future<void> reconcile(List<Reminder> reminders);
  Future<void> cancel(Iterable<int> ids);
  Future<void> cancelAll();
  Future<List<PendingReminder>> getPending();
}

class NotificationLocalDataSourceImpl implements NotificationLocalDataSource {
  NotificationLocalDataSourceImpl(this._plugin, this._prefs);
  final FlutterLocalNotificationsPlugin _plugin;
  final SharedPrefs _prefs;

  final _taps = StreamController<ReminderTap>.broadcast();
  Future<void>? _initialization;

  static const _channelId = 'reminders';

  @override
  Stream<ReminderTap> get taps => _taps.stream;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
  IOSFlutterLocalNotificationsPlugin? get _ios =>
      _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();

  @override
  Future<void> initialize() => _initialization ??= _initialize();

  Future<void> _initialize() async {
    tzdata.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_notification'),
        // Permission is asked for only when the user opts in.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        final payload = ReminderPayload.tryDecode(response.payload);
        if (payload != null) _taps.add(payload.toTap());
      },
    );
  }

  @override
  Future<ReminderTap?> launchTap() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details == null || !details.didNotificationLaunchApp) return null;
    return ReminderPayload.tryDecode(details.notificationResponse?.payload)?.toTap();
  }

  @override
  Future<ReminderPermission> getPermission() async {
    if (_android case final android?) {
      return ReminderPermission(
        granted: await android.areNotificationsEnabled() ?? false,
        exact: await android.canScheduleExactNotifications() ?? false,
      );
    }
    final options = await _ios?.checkPermissions();
    return ReminderPermission(granted: options?.isEnabled ?? false, exact: true);
  }

  @override
  Future<ReminderPermission> requestPermission() async {
    await initialize();
    await _android?.requestNotificationsPermission();
    await _ios?.requestPermissions(alert: true, badge: true, sound: true);
    return getPermission();
  }

  @override
  Future<ReminderPermission> requestExactAlarms() async {
    await _android?.requestExactAlarmsPermission();
    return getPermission();
  }

  @override
  Future<void> openSystemSettings() async => openAppSettings();

  @override
  Future<void> reconcile(List<Reminder> reminders) async {
    await initialize();
    // Read on every run, so a changed device time zone is picked up.
    final zoneName = (await FlutterTimezone.getLocalTimezone()).identifier;
    final zone = tz.timeZoneDatabase.locations[zoneName] ?? tz.UTC;
    final locale = _prefs.language ?? 'en';
    await initializeDateFormatting(locale);
    final l10n = lookupAppLocalizations(Locale(locale));
    final exact = (await getPermission()).exact;

    final wanted = {for (final r in reminders) r.id: r};
    final pending = await _plugin.pendingNotificationRequests();
    for (final request in pending) {
      if (!wanted.containsKey(request.id)) await _plugin.cancel(id: request.id);
    }
    final current = {for (final p in pending) p.id: p.payload};

    for (final reminder in wanted.values) {
      final eventAt = tz.TZDateTime.from(reminder.eventAt, zone);
      final when = DateFormat.MMMEd(locale).add_jm().format(eventAt);
      final isJob = reminder.kind.target == ReminderTarget.job;
      final title = isJob ? l10n.reminderDeadlineTitle : l10n.reminderInterviewTitle;
      final body = isJob
          ? l10n.reminderDeadlineBody(reminder.title, when)
          : l10n.reminderInterviewBody(reminder.title, when);
      final payload = ReminderPayload(
        uid: reminder.uid,
        target: reminder.kind.target,
        targetId: reminder.targetId,
        fireAt: reminder.fireAt,
        signature: '$body|$zoneName|$exact',
      ).encode();
      if (current[reminder.id] == payload) continue; // already scheduled, unchanged

      // Scheduling an existing id replaces it, so this also reschedules.
      await _plugin.zonedSchedule(
        id: reminder.id,
        title: title,
        body: body,
        payload: payload,
        scheduledDate: tz.TZDateTime.from(reminder.fireAt, zone),
        androidScheduleMode: exact
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            l10n.reminderChannelName,
            channelDescription: l10n.reminderChannelDescription,
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
      );
    }
    debugPrint('Reminders reconciled: ${wanted.length} pending');
  }

  @override
  Future<void> cancel(Iterable<int> ids) async {
    for (final id in ids) {
      await _plugin.cancel(id: id);
    }
  }

  @override
  Future<void> cancelAll() => _plugin.cancelAll();

  @override
  Future<List<PendingReminder>> getPending() async {
    final requests = await _plugin.pendingNotificationRequests();
    return [
      for (final r in requests)
        PendingReminder(
          id: r.id,
          title: r.title ?? '',
          body: r.body ?? '',
          fireAt: ReminderPayload.tryDecode(r.payload)?.fireAt,
        ),
    ]..sort((a, b) => (a.fireAt ?? DateTime(9999)).compareTo(b.fireAt ?? DateTime(9999)));
  }
}
