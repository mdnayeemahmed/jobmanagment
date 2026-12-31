import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:material_ui/material_ui.dart';

class AppSnackbar {
  static void success(BuildContext context, String message, {SnackBarAction? action}) =>
      _show(context, message, AppColor.lime, Icons.check_circle_outline, action);

  static void info(BuildContext context, String message) =>
      _show(context, message, const Color(0xFF9CC2FF), Icons.info_outline, null);

  static void failure(BuildContext context, Failure failure) =>
      _show(context, failure.message(context.l10n), const Color(0xFFFF9A8F), Icons.error_outline, null);

  static void _show(
    BuildContext context,
    String message,
    Color color,
    IconData icon,
    SnackBarAction? action,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          persist: false,
          action: action,
          content: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 12),
              Expanded(child: Text(message)),
            ],
          ),
        ),
      );
  }
}
