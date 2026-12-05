import 'package:blog_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('list -> detail, next/previous, back to list', (tester) async {
    await tester.pumpWidget(const MainApp());

    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    expect(find.text("1 / 3"), findsOneWidget);

    await tester.tap(find.byTooltip("Nächster Blog"));
    await tester.pumpAndSettle();
    expect(find.text("2 / 3"), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(FloatingActionButton), findsOneWidget); // back on the list
  });

  testWidgets('settings, editor and delete dialog are reachable', (tester) async {
    await tester.pumpWidget(const MainApp());

    await tester.tap(find.byTooltip("Einstellungen"));
    await tester.pumpAndSettle();
    expect(find.text("Sprache"), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text("Neuer Beitrag"), findsWidgets);
    await tester.tap(find.byTooltip("Speichern"));
    await tester.pump();
    expect(find.text("Darf nicht leer sein"), findsNWidgets(2)); // empty form is rejected
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Bearbeiten"));
    await tester.pumpAndSettle();
    expect(find.text("Beitrag bearbeiten"), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip("Löschen"));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, "Löschen"));
    await tester.pumpAndSettle();
    expect(find.byType(FloatingActionButton), findsOneWidget); // back on the list
  });
}
