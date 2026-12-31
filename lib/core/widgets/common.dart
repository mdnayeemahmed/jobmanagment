import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:material_ui/material_ui.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, required this.tint});
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: context.color.tint(tint), borderRadius: BorderRadius.circular(20)),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      child: Text(
        label,
        style: TextStyle(color: context.color.readable(tint), fontSize: 12, fontWeight: FontWeight.w700),
      ),
    ),
  );
}

/// An icon with one line of detail.
class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: context.color.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: TextStyle(color: context.color.textSecondary)),
        ),
      ],
    ),
  );
}

/// A titled block of text. Shows nothing when there is no text.
class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.title, required this.text});
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => text.trim().isEmpty
      ? const SizedBox.shrink()
      : Padding(
          padding: EdgeInsets.only(top: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.heading),
              SizedBox(height: 6.h),
              Text(text, style: const TextStyle(height: 1.5)),
            ],
          ),
        );
}

/// A titled group of short texts, such as skills. Shows nothing when empty.
class ChipSection extends StatelessWidget {
  const ChipSection({super.key, required this.title, required this.items});
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) => items.isEmpty
      ? const SizedBox.shrink()
      : Padding(
          padding: EdgeInsets.only(top: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.heading),
              SizedBox(height: 10.h),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [for (final item in items) StatusChip(label: item, tint: context.color.primary)],
              ),
            ],
          ),
        );
}

Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(context.l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(action)),
        ],
      ),
    ) ??
    false;

/// Asks for a date, then a time. Null when either step is cancelled.
Future<DateTime?> pickDateTime(BuildContext context, {DateTime? initial, bool allowPast = false}) async {
  final now = DateTime.now();
  final start = initial ?? now.add(const Duration(days: 1));
  final first = allowPast ? DateTime(now.year - 1) : now;
  final date = await showDatePicker(
    context: context,
    initialDate: start.isBefore(first) ? first : start,
    firstDate: first,
    lastDate: DateTime(now.year + 3),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(start));
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}
