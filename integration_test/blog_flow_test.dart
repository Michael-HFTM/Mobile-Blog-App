import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test/test_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('create a blog, find it in the list and delete it', (tester) async {
    const title = "Integrationstest";
    await pumpApp(tester);
    expect(find.text(title), findsNothing);

    // create
    await tester.tap(find.text("Neuer Beitrag"));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, "Titel"), title);
    await tester.enterText(find.widgetWithText(TextFormField, "Inhalt"), "Erstellt auf dem Gerät");
    await tester.tap(find.text("Speichern"));
    await tester.pumpAndSettle();

    // shown in the list
    await tester.scrollUntilVisible(find.text(title), 200, scrollable: find.byType(Scrollable));
    expect(find.text(title), findsOneWidget);

    // delete
    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
    expect(find.text("Erstellt auf dem Gerät"), findsOneWidget);
    await tester.tap(find.byTooltip("Löschen"));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, "Löschen"));
    await tester.pumpAndSettle();

    expect(find.text(title), findsNothing);
    expect(find.text("Flutter Grundlagen"), findsOneWidget); // back on the list
  });
}
