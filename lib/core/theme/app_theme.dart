import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData get light => _build(Brightness.light, AppPalette.light);
  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette palette) {
    final dark = brightness == Brightness.dark;
    final primary = dark ? AppColor.lime : AppColor.forest;
    final onPrimary = dark ? AppColor.ink : Colors.white;
    final text = dark ? const Color(0xFFEFF5EE) : AppColor.ink;
    final muted = dark ? const Color(0xFFA3B5AB) : AppColor.neutral;
    final scheme = ColorScheme.fromSeed(seedColor: AppColor.forest, brightness: brightness).copyWith(
      primary: primary,
      onPrimary: onPrimary,
      secondaryContainer: primary,
      onSecondaryContainer: onPrimary,
      primaryContainer: AppColor.lime,
      onPrimaryContainer: AppColor.ink,
      surface: palette.card,
      onSurface: text,
      onSurfaceVariant: muted,
      surfaceContainerLow: palette.card,
      surfaceContainer: palette.card,
      surfaceContainerHigh: palette.card,
      surfaceContainerHighest: palette.border,
      outline: muted,
      outlineVariant: palette.border,
      error: dark ? const Color(0xFFFF9A8F) : AppColor.error,
    );

    TextStyle style(double size, FontWeight weight, [double height = 1.4]) =>
        TextStyle(fontSize: size, fontWeight: weight, height: height, letterSpacing: 0, color: text);
    const pill = StadiumBorder();
    final label = style(15, FontWeight.w700, 1.2);
    OutlineInputBorder field(Color color, [double width = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: color, width: width),
    );

    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: palette.background,
      textTheme: TextTheme(
        displayMedium: style(52, FontWeight.w800, 1),
        headlineMedium: style(30, FontWeight.w800, 1.15),
        headlineSmall: style(25, FontWeight.w800, 1.2),
        titleLarge: style(21, FontWeight.w800, 1.25),
        titleMedium: style(16, FontWeight.w600, 1.35),
        titleSmall: style(14, FontWeight.w600, 1.35),
        bodyLarge: style(16, FontWeight.w400),
        bodyMedium: style(14, FontWeight.w400, 1.45),
        bodySmall: style(12.5, FontWeight.w400),
        labelLarge: style(14, FontWeight.w700, 1.2),
        labelMedium: style(12, FontWeight.w600, 1.2),
      ),
      dividerTheme: DividerThemeData(color: palette.border, space: 1),
      appBarTheme: AppBarThemeData(
        backgroundColor: palette.background,
        foregroundColor: text,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: style(21, FontWeight.w800, 1.25),
      ),
      cardTheme: CardThemeData(
        color: palette.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: palette.border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(64, 54), shape: pill, textStyle: label),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 54),
          shape: pill,
          textStyle: label,
          side: BorderSide(color: primary.withValues(alpha: 0.35), width: 1.5),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(minimumSize: const Size(48, 48), textStyle: label),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColor.lime,
        foregroundColor: AppColor.ink,
        shape: pill,
        elevation: 3,
        extendedTextStyle: label,
      ),
      chipTheme: ChipThemeData(
        shape: pill,
        side: BorderSide(color: palette.border),
        backgroundColor: palette.card,
        selectedColor: primary,
        checkmarkColor: onPrimary,
        showCheckmark: false,
        labelStyle: style(13.5, FontWeight.w600, 1.2).copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected) ? onPrimary : text,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: palette.card,
        indicatorColor: primary,
        elevation: 0,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 23,
            color: states.contains(WidgetState.selected) ? (dark ? AppColor.ink : AppColor.lime) : muted,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return style(
            12,
            selected ? FontWeight.w700 : FontWeight.w500,
            1.2,
          ).copyWith(color: selected ? text : muted);
        }),
      ),
      listTileTheme: ListTileThemeData(
        titleTextStyle: style(15.5, FontWeight.w600, 1.35),
        subtitleTextStyle: style(13, FontWeight.w400).copyWith(color: muted),
        iconColor: primary,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? (dark ? AppColor.ink : AppColor.lime) : null,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: style(21, FontWeight.w800, 1.25),
        contentTextStyle: style(15, FontWeight.w400, 1.5).copyWith(color: muted),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.background,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColor.ink,
        actionTextColor: AppColor.lime,
        contentTextStyle: style(14, FontWeight.w600, 1.35).copyWith(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primary, linearTrackColor: palette.border),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: palette.card,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
        hintStyle: style(15, FontWeight.w400).copyWith(color: muted),
        border: field(palette.border),
        enabledBorder: field(palette.border),
        focusedBorder: field(primary, 2),
      ),
    );
  }
}
