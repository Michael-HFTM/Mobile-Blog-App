import 'package:blog_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> openFirstBlogAndTapDelete(WidgetTester tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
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
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text("Flutter Grundlagen"), findsOneWidget);
  });
}
