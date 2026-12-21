import 'package:blog_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Own file: editing changes the shared repository.
void main() {
  testWidgets('edited blog is shown on the detail page and in the list', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Bearbeiten"));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, "Flutter Grundlagen"), "Neuer Titel");
    await tester.tap(find.byTooltip("Speichern"));
    await tester.pumpAndSettle();
    expect(find.text("Beitrag bearbeiten"), findsNothing);
    expect(find.text("Neuer Titel"), findsWidgets); // app bar and body of the detail page

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text("Neuer Titel"), findsOneWidget);
    expect(find.text("Flutter Grundlagen"), findsNothing);
  });

  testWidgets('empty title is rejected', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text("ListView vs. Column"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Bearbeiten"));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, "ListView vs. Column"), "");
    await tester.tap(find.byTooltip("Speichern"));
    await tester.pump();
    expect(find.text("Darf nicht leer sein"), findsOneWidget);
    expect(find.text("Beitrag bearbeiten"), findsOneWidget); // still on the edit page
  });
}
