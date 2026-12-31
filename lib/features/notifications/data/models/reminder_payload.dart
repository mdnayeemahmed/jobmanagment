import 'dart:convert';

import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';

/// The JSON carried by a notification. It identifies the target of a tap and
/// fingerprints everything shown, so reconciling can spot an outdated reminder.
class ReminderPayload {
  const ReminderPayload({
    required this.uid,
    required this.target,
    required this.targetId,
    required this.fireAt,
    required this.signature,
  });

  final String uid;
  final ReminderTarget target;
  final String targetId;
  final DateTime fireAt;
  final String signature;

  String encode() => jsonEncode({
    'uid': uid,
    'target': target.name,
    'id': targetId,
    'fireAt': fireAt.millisecondsSinceEpoch,
    'sig': signature,
  });

  static ReminderPayload? tryDecode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return ReminderPayload(
        uid: map['uid'] as String,
        target: ReminderTarget.values.byName(map['target'] as String),
        targetId: map['id'] as String,
        fireAt: DateTime.fromMillisecondsSinceEpoch(map['fireAt'] as int, isUtc: true),
        signature: map['sig'] as String? ?? '',
      );
    } catch (_) {
      return null;
    }
  }

  ReminderTap toTap() => ReminderTap(uid: uid, target: target, targetId: targetId);
}
