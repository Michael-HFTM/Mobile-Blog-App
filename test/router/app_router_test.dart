import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';

void main() {
  testWidgets('list -> detail, next/previous, back to list', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    expect(find.text("1 / 3"), findsOneWidget);

    await tester.tap(find.byTooltip("Nächster Beitrag"));
    await tester.pumpAndSettle();
    expect(find.text("2 / 3"), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text("ListView vs. Column"), findsOneWidget);
    expect(find.text("2 / 3"), findsNothing);
  });

  testWidgets('navbar reaches settings and editor; edit and delete from detail', (tester) async {
    tester.view.physicalSize = const Size(400, 800); // phone size -> bottom bar
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await pumpApp(tester);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.text("Einstellungen"));
    await tester.pumpAndSettle();
    expect(find.text("Sprache"), findsOneWidget);

    await tester.tap(find.text("Neuer Beitrag"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Speichern"));
    await tester.pump();
    expect(find.text("Darf nicht leer sein"), findsNWidgets(2));

    await tester.tap(find.text("Blogs"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Flutter Grundlagen"));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Bearbeiten"));
    await tester.pumpAndSettle();
    expect(find.text("Beitrag bearbeiten"), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip("Löschen"));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, "Löschen"));
    await tester.pumpAndSettle();
    expect(find.text("1 / 3"), findsNothing);
    expect(find.text("Flutter Grundlagen"), findsNothing); // deleted
    expect(find.text("ListView vs. Column"), findsOneWidget);
  });

  testWidgets('wide screen shows a side rail instead of the bottom bar', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await pumpApp(tester);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
