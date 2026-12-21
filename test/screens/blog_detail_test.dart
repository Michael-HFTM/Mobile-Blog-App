import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';

void main() {
  Future<void> openFirstBlogAndTapDelete(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Löschen"));
    await tester.pumpAndSettle();
  }

  testWidgets('confirmed delete removes the blog and returns to the list', (tester) async {
    await openFirstBlogAndTapDelete(tester);
    await tester.tap(find.widgetWithText(TextButton, "Löschen"));
    await tester.pumpAndSettle();

    expect(find.text("Flutter Grundlagen"), findsNothing);
    expect(find.text("ListView vs. Column"), findsOneWidget);
  });

  testWidgets('cancelled delete keeps the blog', (tester) async {
    await openFirstBlogAndTapDelete(tester);
    await tester.tap(find.text("Abbrechen"));
    await tester.pumpAndSettle();

    expect(find.text("1 / 3"), findsOneWidget); // still on the detail page
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text("Flutter Grundlagen"), findsOneWidget);
  });

  for (final (locale, texts) in [
    (
      const Locale("de"),
      (
        tooltips: [
          "Bearbeiten",
          "Löschen",
          "Nächster Beitrag",
          "Vorheriger Beitrag",
          "Gefällt mir",
        ],
        dialog: ["Beitrag löschen?", "Dieser Beitrag wird endgültig gelöscht.", "Abbrechen"],
      ),
    ),
    (
      const Locale("en"),
      (
        tooltips: ["Edit", "Delete", "Next post", "Previous post", "Like"],
        dialog: ["Delete post?", "This post will be deleted permanently.", "Cancel"],
      ),
    ),
  ]) {
    testWidgets('detail page and delete dialog in $locale', (tester) async {
      await pumpApp(tester, locale: locale);
      await tester.tap(find.text("Flutter Grundlagen"));
      await tester.pumpAndSettle();

      expect(find.text("1 / 3"), findsOneWidget);
      for (final tooltip in texts.tooltips) {
        expect(find.byTooltip(tooltip), findsOneWidget);
      }

      await tester.tap(find.byTooltip(texts.tooltips[1]));
      await tester.pumpAndSettle();
      for (final text in texts.dialog) {
        expect(find.text(text), findsOneWidget);
      }
    });
  }
}
