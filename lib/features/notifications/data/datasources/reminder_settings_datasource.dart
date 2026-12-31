import 'dart:convert';

import 'package:jobmanagment/core/services/shared_prefs.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder_settings.dart';

/// Reminder choices belong to this device, so they are stored on it, per user.
class ReminderSettingsDataSource {
  const ReminderSettingsDataSource(this._prefs);
  final SharedPrefs _prefs;

  String _key(String uid) => 'reminder_settings_$uid';

  ReminderSettings load(String uid) {
    final raw = _prefs.getString(_key(uid));
    if (raw == null) return const ReminderSettings();
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final disabled = (map['disabled'] as List).toSet();
    return ReminderSettings(
      enabled: map['enabled'] as bool,
      disabledKinds: ReminderKind.values.where((k) => disabled.contains(k.name)).toSet(),
    );
  }

  Future<void> save(String uid, ReminderSettings settings) => _prefs.setString(
    _key(uid),
    jsonEncode({'enabled': settings.enabled, 'disabled': settings.disabledKinds.map((k) => k.name).toList()}),
  );
}
