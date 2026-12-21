import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  // same blue as the launcher icon
  static const seedColor = Color(0xFF2E5E8C);

  static const fontFamily = 'Inter';

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor, brightness: brightness);
    final base = ThemeData(colorScheme: colorScheme, fontFamily: fontFamily);

    return base.copyWith(
      textTheme: _textTheme(base.textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: colorScheme.onPrimaryContainer,
        ),
      ),
      cardTheme: const CardThemeData(margin: EdgeInsets.symmetric(vertical: 6.0)),
    );
  }

  static TextTheme _textTheme(TextTheme base) {
    TextStyle? heading(TextStyle? style) => style?.copyWith(fontWeight: FontWeight.bold);

    return base.copyWith(
      displayLarge: heading(base.displayLarge),
      displayMedium: heading(base.displayMedium),
      displaySmall: heading(base.displaySmall),
      headlineLarge: heading(base.headlineLarge),
      headlineMedium: heading(base.headlineMedium),
      headlineSmall: heading(base.headlineSmall),
      titleLarge: heading(base.titleLarge),
      titleMedium: heading(base.titleMedium),
      bodyLarge: base.bodyLarge?.copyWith(height: 1.6),
    );
  }
}
