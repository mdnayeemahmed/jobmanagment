import 'dart:convert';

import 'package:equatable/equatable.dart';

enum ReminderTarget { job, application }

/// When a reminder fires, relative to the event it is about.
enum ReminderKind {
  deadline72h(ReminderTarget.job, Duration(hours: 72)),
  deadline24h(ReminderTarget.job, Duration(hours: 24)),
  deadline1h(ReminderTarget.job, Duration(hours: 1)),
  interview24h(ReminderTarget.application, Duration(hours: 24)),
  interview30m(ReminderTarget.application, Duration(minutes: 30));

  const ReminderKind(this.target, this.before);
  final ReminderTarget target;
  final Duration before;
}

/// One notification that should be pending on this device.
class Reminder extends Equatable {
  const Reminder({
    required this.uid,
    required this.kind,
    required this.targetId,
    required this.title,
    required this.eventAt,
  });

  final String uid;
  final ReminderKind kind;

  /// The job id, or the application id for interviews.
  final String targetId;
  final String title;

  /// The deadline or interview time (UTC).
  final DateTime eventAt;

  DateTime get fireAt => eventAt.subtract(kind.before);

  int get id => idFor(uid, kind, targetId);

  /// A stable 31-bit id (FNV-1a): the same reminder always gets the same id on
  /// every launch, so scheduling it again replaces it instead of duplicating it.
  static int idFor(String uid, ReminderKind kind, String targetId) {
    var hash = 0x811c9dc5;
    for (final byte in utf8.encode('$uid|${kind.name}|$targetId')) {
      hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
    }
    return hash & 0x7fffffff;
  }

  @override
  List<Object?> get props => [uid, kind, targetId, title, eventAt];
}

/// A notification waiting on the device.
class PendingReminder extends Equatable {
  const PendingReminder({required this.id, required this.title, required this.body, this.fireAt});
  final int id;
  final String title;
  final String body;
  final DateTime? fireAt;

  @override
  List<Object?> get props => [id, title, body, fireAt];
}

/// Where a tapped reminder leads, and whose reminder it was.
class ReminderTap extends Equatable {
  const ReminderTap({required this.uid, required this.target, required this.targetId});
  final String uid;
  final ReminderTarget target;
  final String targetId;

  @override
  List<Object?> get props => [uid, target, targetId];
}
