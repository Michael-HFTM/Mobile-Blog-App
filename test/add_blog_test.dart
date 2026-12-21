import 'package:blog_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Own file: adding changes the shared repository, the other tests expect 3 blogs.
void main() {
  testWidgets('a new blog from the form shows up in the list', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text("Neuer Beitrag"));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, "Titel"), "Mein neuer Blog");
    await tester.enterText(find.widgetWithText(TextFormField, "Inhalt"), "Hallo Welt");
    await tester.tap(find.byTooltip("Speichern"));
    await tester.pumpAndSettle();

    expect(find.text("Mein neuer Blog"), findsOneWidget);

    await tester.tap(find.text("Neuer Beitrag"));
    await tester.pumpAndSettle();
    expect(find.text("Hallo Welt"), findsNothing);
  });
}
