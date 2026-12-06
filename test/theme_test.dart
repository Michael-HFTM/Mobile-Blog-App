import 'package:blog_app/main.dart';
import 'package:blog_app/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('all text styles use the same font, headings are bold', () {
    for (final theme in [AppTheme.light, AppTheme.dark]) {
      final textTheme = theme.textTheme;
      expect(textTheme.headlineSmall?.fontFamily, AppTheme.fontFamily);
      expect(textTheme.titleMedium?.fontFamily, AppTheme.fontFamily);
      expect(textTheme.bodyMedium?.fontFamily, AppTheme.fontFamily);
      expect(textTheme.labelLarge?.fontFamily, AppTheme.fontFamily);
      expect(theme.appBarTheme.titleTextStyle?.fontFamily, AppTheme.fontFamily);
      expect(textTheme.headlineSmall?.fontWeight, FontWeight.bold);
    }
  });

  testWidgets('app uses the theme', (tester) async {
    await tester.pumpWidget(const MainApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, "Blog App");
    expect(app.theme?.colorScheme.brightness, Brightness.light);
    expect(app.darkTheme?.colorScheme.brightness, Brightness.dark);
  });

  testWidgets('theme mode can be changed in the settings', (tester) async {
    tester.view.physicalSize = const Size(400, 800); // phone size -> bottom bar
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MainApp());
    ThemeMode themeMode() => tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode!;
    expect(themeMode(), ThemeMode.system);

    await tester.tap(find.text("Einstellungen"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Dunkel"));
    await tester.pumpAndSettle();
    expect(themeMode(), ThemeMode.dark);
    expect(Theme.of(tester.element(find.text("Dunkel"))).brightness, Brightness.dark);

    await tester.tap(find.text("Hell"));
    await tester.pumpAndSettle();
    expect(themeMode(), ThemeMode.light);
  });
}
