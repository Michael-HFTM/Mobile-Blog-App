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
}
