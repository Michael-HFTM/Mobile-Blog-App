import 'package:material_ui/material_ui.dart';

// Central look of the app: colors and fonts are defined here once and read in
// the widgets via Theme.of(context), never hard-coded.
abstract final class AppTheme {
  // same blue as the launcher icon; Material 3 derives all other colors from it
  static const seedColor = Color(0xFF2E5E8C);

  // one font for the whole app; bundled in assets/fonts, registered in pubspec.yaml
  static const fontFamily = 'Inter';

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor, brightness: brightness);
    // fontFamily here applies to every text style, incl. buttons, inputs and nav labels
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

  // Same font everywhere; headings stand out by weight only.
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
      bodyLarge: base.bodyLarge?.copyWith(height: 1.6), // easier to read long posts
    );
  }
}
