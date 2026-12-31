import 'package:material_ui/material_ui.dart';

class AppColor {
  const AppColor(this.context);
  final BuildContext context;

  /// Bottle green carries the hero areas, lime marks the one thing to notice.
  static const forest = Color(0xFF0B3B2C);
  static const forestSoft = Color(0xFF14523E);
  static const lime = Color(0xFFC9F26B);
  static const ink = Color(0xFF0E1F18);

  static const success = Color(0xFF1C7A4B);
  static const error = Color(0xFFC9372C);
  static const warning = Color(0xFFA86400);
  static const info = Color(0xFF2458B8);
  static const violet = Color(0xFF6C3BAA);
  static const neutral = Color(0xFF5C6A61);

  bool get isDarkMode => Theme.of(context).brightness == Brightness.dark;

  Color get primary => isDarkMode ? lime : forest;
  Color get onPrimary => isDarkMode ? ink : Colors.white;
  Color get card => isDarkMode ? AppPalette.dark.card : AppPalette.light.card;
  Color get border => isDarkMode ? AppPalette.dark.border : AppPalette.light.border;
  Color get textSecondary => isDarkMode ? const Color(0xFFA3B5AB) : neutral;

  /// Background of the hero areas. Text on it is white in both themes.
  Color get hero => isDarkMode ? const Color(0xFF0F2E24) : forest;

  /// Status colours stay readable on both themes.
  Color readable(Color base) => isDarkMode ? Color.lerp(base, Colors.white, 0.55)! : base;
  Color tint(Color base) => readable(base).withValues(alpha: isDarkMode ? 0.16 : 0.10);
}

/// The surfaces of one theme.
enum AppPalette {
  light(background: Color(0xFFF2F5EC), card: Colors.white, border: Color(0xFFDFE6D8)),
  dark(background: Color(0xFF08130E), card: Color(0xFF10211A), border: Color(0xFF223A30));

  const AppPalette({required this.background, required this.card, required this.border});
  final Color background;
  final Color card;
  final Color border;
}
