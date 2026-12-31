import 'package:jobmanagment/core/utils/extension.dart';
import 'package:material_ui/material_ui.dart';

/// Initials on a colour that always stays the same for the same name.
/// Square for companies, round for people.
class Monogram extends StatelessWidget {
  const Monogram(this.name, {super.key, this.size = 48, this.round = false});
  final String name;
  final double size;
  final bool round;

  static const _pairs = [
    (Color(0xFFDDF5C2), Color(0xFF2C5A12)),
    (Color(0xFFFFE3C7), Color(0xFF8A3F06)),
    (Color(0xFFDCE6FF), Color(0xFF1F418F)),
    (Color(0xFFF8DAE6), Color(0xFF8B1F50)),
    (Color(0xFFD2F1EC), Color(0xFF0C5A50)),
    (Color(0xFFEADFFB), Color(0xFF552A92)),
  ];

  static String initials(String name) => name
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => word.characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = _pairs[name.codeUnits.fold(0, (a, b) => a + b) % _pairs.length];
    final dark = context.color.isDarkMode;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: dark ? background.withValues(alpha: 0.18) : background,
          borderRadius: BorderRadius.circular(round ? size / 2 : size * 0.3),
        ),
        child: Text(
          initials(name),
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            fontSize: size * 0.36,
            height: 1.1,
            fontWeight: FontWeight.w800,
            color: dark ? background : foreground,
          ),
        ),
      ),
    );
  }
}
