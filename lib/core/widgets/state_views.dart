import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/utils/labels.dart';
import 'package:material_ui/material_ui.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: CircularProgressIndicator());
}

class EmptyView extends StatelessWidget {
  const EmptyView({super.key, required this.message, this.icon = Icons.inbox_outlined, this.action});
  final String message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) => _Message(icon: icon, message: message, action: action);
}

class FailureView extends StatelessWidget {
  const FailureView({super.key, required this.failure, required this.onRetry});
  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _Message(
    icon: failure is NetworkFailure ? Icons.wifi_off : Icons.error_outline,
    message: failure.message(context.l10n),
    action: OutlinedButton(onPressed: onRetry, child: Text(context.l10n.retry)),
  );
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.message, this.action});
  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(color: AppColor.lime, shape: BoxShape.circle),
            child: Icon(icon, size: 42, color: AppColor.forest),
          ),
          const SizedBox(height: 20),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, height: 1.5, color: context.color.textSecondary),
          ),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    ),
  );
}
