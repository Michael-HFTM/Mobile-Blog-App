import 'package:material_ui/material_ui.dart';

// Central look of the app: colors and fonts are defined here once and read in
// the widgets via Theme.of(context), never hard-coded.
abstract final class AppTheme {
  // same blue as the launcher icon; Material 3 derives all other colors from it
  static const seedColor = Color(0xFF2E5E8C);

  // bundled in assets/fonts, registered in pubspec.yaml
  static const _headingFont = 'Merriweather';

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor, brightness: brightness);
    final base = ThemeData(colorScheme: colorScheme);

    return base.copyWith(
      textTheme: _textTheme(base.textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontFamily: _headingFont,
          fontWeight: FontWeight.bold,
          color: colorScheme.onPrimaryContainer,
        ),
      ),
      cardTheme: const CardThemeData(margin: EdgeInsets.symmetric(vertical: 6.0)),
    );
  }

  // Headings in the serif Merriweather, body text stays in the default font.
  static TextTheme _textTheme(TextTheme base) {
    TextStyle? heading(TextStyle? style) =>
        style?.copyWith(fontFamily: _headingFont, fontWeight: FontWeight.bold);

    return base.copyWith(
      displayLarge: heading(base.displayLarge),
      displayMedium: heading(base.displayMedium),
      displaySmall: heading(base.displaySmall),
      headlineLarge: heading(base.headlineLarge),
      headlineMedium: heading(base.headlineMedium),
      headlineSmall: heading(base.headlineSmall),
      titleLarge: heading(base.titleLarge),
      titleMedium: heading(base.titleMedium),
      bodyLarge: base.bodyLarge?.copyWith(height: 1.6), // easier to read long posts
    );
  }
}
