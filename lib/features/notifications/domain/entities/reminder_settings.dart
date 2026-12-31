import 'package:equatable/equatable.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';

/// Reminders are opt-in: nothing is scheduled until [enabled] is true.
class ReminderSettings extends Equatable {
  const ReminderSettings({this.enabled = false, this.disabledKinds = const {}});

  final bool enabled;
  final Set<ReminderKind> disabledKinds;

  bool allows(ReminderKind kind) => enabled && !disabledKinds.contains(kind);

  ReminderSettings withEnabled(bool value) => ReminderSettings(enabled: value, disabledKinds: disabledKinds);

  ReminderSettings withKind(ReminderKind kind, {required bool on}) => ReminderSettings(
    enabled: enabled,
    disabledKinds: on ? ({...disabledKinds}..remove(kind)) : {...disabledKinds, kind},
  );

  @override
  List<Object?> get props => [enabled, disabledKinds];
}

class ReminderPermission extends Equatable {
  const ReminderPermission({required this.granted, required this.exact});

  final bool granted;

  /// Without this Android may deliver reminders some minutes late.
  final bool exact;

  @override
  List<Object?> get props => [granted, exact];
}
