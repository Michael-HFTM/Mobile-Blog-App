import 'package:blog_app/settings/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';

void main() {
  Future<void> openSettings(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  for (final (locale, texts) in [
    (
      const Locale("de"),
      (settings: "Einstellungen", sections: ["Design", "Sprache"], dark: "Dunkel"),
    ),
    (const Locale("en"), (settings: "Settings", sections: ["Theme", "Language"], dark: "Dark")),
  ]) {
    testWidgets('shows the settings in $locale', (tester) async {
      await pumpApp(tester, locale: locale);
      await openSettings(tester, texts.settings);

      for (final section in texts.sections) {
        expect(find.text(section), findsOneWidget);
      }
      expect(find.text(texts.dark), findsOneWidget);
      // language names are always shown in their own language
      expect(find.text("Deutsch"), findsOneWidget);
      expect(find.text("English"), findsOneWidget);
    });
  }

  testWidgets('switching the language changes the texts and is saved', (tester) async {
    final settings = await pumpApp(tester, locale: const Locale("de"));
    await openSettings(tester, "Einstellungen");

    await tester.tap(find.text("English"));
    await tester.pumpAndSettle();
    expect(find.text("Settings"), findsWidgets); // app bar and navigation
    expect(find.text("Einstellungen"), findsNothing);
    expect((await AppSettings.load()).locale, const Locale("en"));

    await tester.tap(find.text("System").last); // language, below the theme
    await tester.pumpAndSettle();
    expect(settings.locale, isNull);
    expect(find.text("Settings"), findsWidgets); // test environment runs in en_US
  });

  testWidgets('chosen theme mode is saved', (tester) async {
    await pumpApp(tester);
    await openSettings(tester, "Einstellungen");

    await tester.tap(find.text("Dunkel"));
    await tester.pumpAndSettle();
    expect((await AppSettings.load()).themeMode, ThemeMode.dark);
  });
}
