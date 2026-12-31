import 'package:flutter/services.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:material_ui/material_ui.dart';

/// The deep green area at the top of the main pages, with rising steps behind
/// the content. Everything inside uses white text.
class HeroPanel extends StatelessWidget {
  const HeroPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 16, 20, 24),
    this.underStatusBar = true,
    this.radius = 32,
  });
  final Widget child;
  final EdgeInsets padding;

  /// False when an app bar already covers the status bar.
  final bool underStatusBar;
  final double radius;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: ClipRRect(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(radius)),
      child: ColoredBox(
        color: context.color.hero,
        child: CustomPaint(
          painter: const StepsPainter(),
          isComplex: true,
          child: SafeArea(
            top: underStatusBar,
            bottom: false,
            child: Padding(
              padding: padding,
              child: SizedBox(
                width: double.infinity,
                child: OnHero(child: child),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Makes text and icons white, for content on a hero area.
class OnHero extends StatelessWidget {
  const OnHero({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        textTheme: theme.textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        child: IconTheme.merge(
          data: const IconThemeData(color: Colors.white),
          child: child,
        ),
      ),
    );
  }
}

/// An app bar that continues into a [HeroPanel] below it.
/// With [large] it stands alone, as the title of a main page.
AppBar heroAppBar(BuildContext context, {String? title, List<Widget>? actions, bool large = false}) => AppBar(
  backgroundColor: context.color.hero,
  foregroundColor: Colors.white,
  systemOverlayStyle: SystemUiOverlayStyle.light,
  toolbarHeight: large ? 84 : null,
  titleSpacing: large ? 20 : null,
  clipBehavior: Clip.antiAlias,
  shape: large
      ? const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)))
      : null,
  flexibleSpace: large ? const CustomPaint(painter: StepsPainter(), child: SizedBox.expand()) : null,
  titleTextStyle: Theme.of(context).appBarTheme.titleTextStyle
      ?.copyWith(color: Colors.white, fontSize: large ? 27 : null),
  title: title == null ? null : Text(title),
  actions: actions,
);

/// Columns that climb to the right: each application is a step up.
class StepsPainter extends CustomPainter {
  const StepsPainter({this.opacity = 1});
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    const count = 5;
    final step = (size.width * 0.62 / count).clamp(28.0, 72.0);
    final left = size.width - step * count;
    for (var i = 0; i < count; i++) {
      final height = size.height * (0.16 + 0.17 * i);
      final rect = Rect.fromLTWH(left + step * i, size.height - height, step - 3, height);
      canvas.drawRRect(
        RRect.fromRectAndCorners(rect, topLeft: const Radius.circular(8), topRight: const Radius.circular(8)),
        Paint()..color = AppColor.lime.withValues(alpha: (0.025 + 0.018 * i) * opacity),
      );
    }
  }

  @override
  bool shouldRepaint(StepsPainter old) => old.opacity != opacity;
}

/// The app's sign: a small staircase on lime.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: EdgeInsets.all(size * 0.24),
    decoration: BoxDecoration(color: AppColor.lime, borderRadius: BorderRadius.circular(size * 0.3)),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final part in const [0.4, 0.7, 1.0])
          Expanded(
            child: FractionallySizedBox(
              heightFactor: part,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: size * 0.02),
                decoration: BoxDecoration(
                  color: AppColor.forest,
                  borderRadius: BorderRadius.circular(size * 0.05),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
