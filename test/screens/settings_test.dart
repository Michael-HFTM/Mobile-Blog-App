import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/data/in_memory_blog_data_source.dart';
import 'package:blog_app/settings/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';
import '../test_data.dart';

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

  testWidgets('switching the data source shows its blogs and is saved', (tester) async {
    tester.view.physicalSize = const Size(400, 800); // phone size -> bottom bar
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final backend = BlogRepository(InMemoryBlogDataSource([testBlog(title: "Vom Backend")]));
    await pumpApp(tester, backendRepository: backend);

    // open a post first: after switching, the app must return to the list
    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    await openSettings(tester, "Einstellungen");
    expect(find.text("Beispieldaten werden beim Neustart der App zurückgesetzt."), findsOneWidget);

    await tester.tap(find.text("Backend"));
    await tester.pumpAndSettle();
    expect(find.text("Vom Backend"), findsOneWidget); // back on the list
    expect(find.text("Flutter Grundlagen"), findsNothing);
    expect((await AppSettings.load()).useBackend, true);

    await openSettings(tester, "Einstellungen");
    expect(find.text("Beispieldaten werden beim Neustart der App zurückgesetzt."), findsNothing);
    await tester.tap(find.text("Beispieldaten"));
    await tester.pumpAndSettle();
    expect(find.text("Flutter Grundlagen"), findsOneWidget);
  });
}
