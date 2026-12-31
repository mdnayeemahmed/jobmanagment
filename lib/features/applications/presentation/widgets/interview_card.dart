import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/app_snackbar.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class InterviewCard extends StatelessWidget {
  const InterviewCard({super.key, required this.interview, this.actions = const []});
  final Interview interview;
  final List<Widget> actions;

  /// Shows the full address before leaving the app, since an admin typed it.
  Future<void> _open(BuildContext context) async {
    final l = context.l10n;
    final uri = Uri.tryParse(interview.meetingLink);
    if (uri == null || uri.scheme != 'https') return AppSnackbar.info(context, l.errLinkInvalid);
    final yes = await confirm(context, title: l.openLink, message: interview.meetingLink, action: l.open);
    if (!yes) return;
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) AppSnackbar.info(context, l.errLinkInvalid);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final active = interview.isActive;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _dateStub(context, active),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(active ? l.interview : l.interviewCancelled, style: context.heading),
                    InfoRow(icon: Icons.schedule, text: context.dateTime(interview.scheduledAt)),
                    if (interview.location.isNotEmpty)
                      InfoRow(icon: Icons.place_outlined, text: interview.location),
                    if (interview.instructions.isNotEmpty)
                      InfoRow(icon: Icons.notes, text: interview.instructions),
                    if (active && interview.meetingLink.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () => _open(context),
                        icon: const Icon(Icons.videocam_outlined),
                        label: Text(l.joinMeeting),
                      ),
                    ],
                    if (actions.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Wrap(spacing: 4, children: actions),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The day and month, like the stub of a ticket.
  Widget _dateStub(BuildContext context, bool active) => Container(
    width: 84,
    color: active ? context.color.hero : context.color.border,
    padding: const EdgeInsets.symmetric(vertical: 20),
    child: DefaultTextStyle.merge(
      style: TextStyle(color: active ? Colors.white : context.color.textSecondary),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(context.weekday(interview.scheduledAt), style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(
            context.day(interview.scheduledAt),
            style: TextStyle(
              fontSize: 34,
              height: 1.25,
              fontWeight: FontWeight.w800,
              color: active ? AppColor.lime : null,
            ),
          ),
          Text(context.month(interview.scheduledAt), style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    ),
  );
}
