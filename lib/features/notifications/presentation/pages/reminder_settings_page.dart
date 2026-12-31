import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:jobmanagment/core/widgets/state_views.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ReminderSettingsPage extends StatelessWidget {
  const ReminderSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bloc = context.read<NotificationBloc>();
    return Scaffold(
      appBar: heroAppBar(context, title: l.reminderSettings),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          final settings = state.settings;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: Text(l.enableReminders),
                      subtitle: Text(l.enableRemindersHint),
                      value: settings.enabled,
                      onChanged: (on) => bloc.add(NotificationEvent.enabledChanged(enabled: on)),
                    ),
                    if (state.failure != null)
                      ListTile(
                        leading: Icon(Icons.warning_amber, color: Theme.of(context).colorScheme.error),
                        title: Text(state.failure!.message(l)),
                        trailing: TextButton(
                          onPressed: () => bloc.add(const NotificationEvent.systemSettingsRequested()),
                          child: Text(l.openSettings),
                        ),
                      ),
                    if (settings.enabled && state.permission.granted && !state.permission.exact)
                      ListTile(
                        leading: const Icon(Icons.alarm),
                        title: Text(l.inexactWarning),
                        trailing: TextButton(
                          onPressed: () => bloc.add(const NotificationEvent.exactAlarmsRequested()),
                          child: Text(l.allow),
                        ),
                      ),
                    const Divider(),
                    for (final kind in ReminderKind.values)
                      SwitchListTile(
                        title: Text(kind.label(l)),
                        value: settings.allows(kind),
                        onChanged: settings.enabled
                            ? (on) => bloc.add(NotificationEvent.kindChanged(kind, enabled: on))
                            : null,
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 24, 4, 4),
                child: Text(l.scheduledReminders, style: context.heading),
              ),
              if (state.status == ViewStatus.loading) const LinearProgressIndicator(),
              if (state.pending.isEmpty)
                EmptyView(message: l.noScheduledReminders, icon: Icons.notifications_none)
              else
                for (final reminder in state.pending)
                  ListTile(
                    leading: const Icon(Icons.notifications_active_outlined),
                    title: Text(reminder.body),
                    subtitle: reminder.fireAt == null ? null : Text(context.dateTime(reminder.fireAt!)),
                  ),
            ],
          );
        },
      ),
    );
  }
}
