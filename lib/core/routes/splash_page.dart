import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/hero_panel.dart';
import 'package:material_ui/material_ui.dart';

/// Shown while the saved session is checked; the router then moves on.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.color.hero,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const BrandMark(size: 88),
          const SizedBox(height: 16),
          Text(
            context.l10n.appTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 24),
          const CircularProgressIndicator(color: AppColor.lime),
        ],
      ),
    ),
  );
}
