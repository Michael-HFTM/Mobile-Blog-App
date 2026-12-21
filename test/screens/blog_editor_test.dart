import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';

void main() {
  testWidgets('edited blog is shown on the detail page and in the list', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Bearbeiten"));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, "Flutter Grundlagen"), "Neuer Titel");
    await tester.tap(find.text("Speichern"));
    await tester.pumpAndSettle();
    expect(find.text("Beitrag bearbeiten"), findsNothing);
    expect(find.text("Neuer Titel"), findsWidgets); // app bar and body of the detail page

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text("Neuer Titel"), findsOneWidget);
    expect(find.text("Flutter Grundlagen"), findsNothing);
  });

  testWidgets('empty title is rejected', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text("ListView vs. Column"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Bearbeiten"));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, "ListView vs. Column"), "");
    await tester.tap(find.text("Speichern"));
    await tester.pump();
    expect(find.text("Darf nicht leer sein"), findsOneWidget);
    expect(find.text("Beitrag bearbeiten"), findsOneWidget); // still on the edit page
  });

  testWidgets('a new blog from the form shows up in the list', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await pumpApp(tester);
    await tester.tap(find.text("Neuer Beitrag"));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, "Titel"), "Mein neuer Blog");
    await tester.enterText(find.widgetWithText(TextFormField, "Inhalt"), "Hallo Welt");
    await tester.tap(find.text("Speichern"));
    await tester.pumpAndSettle();

    expect(find.text("Mein neuer Blog"), findsOneWidget);

    await tester.tap(find.text("Neuer Beitrag"));
    await tester.pumpAndSettle();
    expect(find.text("Hallo Welt"), findsNothing);
  });

  for (final (locale, texts) in [
    (
      const Locale("de"),
      (
        tab: "Neuer Beitrag",
        fields: ["Titel", "Inhalt"],
        save: "Speichern",
        error: "Darf nicht leer sein",
      ),
    ),
    (
      const Locale("en"),
      (tab: "New post", fields: ["Title", "Content"], save: "Save", error: "Must not be empty"),
    ),
  ]) {
    testWidgets('editor and validation in $locale', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await pumpApp(tester, locale: locale);
      await tester.tap(find.text(texts.tab));
      await tester.pumpAndSettle();

      expect(find.text(texts.tab), findsNWidgets(2)); // app bar and navigation
      for (final field in texts.fields) {
        expect(find.widgetWithText(TextFormField, field), findsOneWidget);
      }
      await tester.tap(find.text(texts.save));
      await tester.pump();
      expect(find.text(texts.error), findsNWidgets(2));
    });
  }
}
