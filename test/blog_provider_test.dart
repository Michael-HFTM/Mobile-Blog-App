import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Own file: likes and new blogs change the shared repository.
void main() {
  testWidgets('like and unlike a blog in the list', (tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
    expect(find.text("4"), findsOneWidget); // "Flutter Grundlagen" has 4 likes

    await tester.tap(find.byTooltip("Gefällt mir").first);
    await tester.pumpAndSettle();
    expect(find.text("5"), findsOneWidget);
    expect(find.byTooltip("Gefällt mir nicht mehr"), findsOneWidget);

    await tester.tap(find.byTooltip("Gefällt mir nicht mehr"));
    await tester.pumpAndSettle();
    expect(find.text("4"), findsOneWidget);
  });

  testWidgets('pull down reloads the list', (tester) async {
    tester.view.physicalSize = const Size(400, 1600); // tall enough for all blogs
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    await BlogRepository.instance.addBlog(title: "Von aussen", content: "Inhalt");
    expect(find.text("Von aussen"), findsNothing);

    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text("Von aussen"), findsOneWidget);
  });
}
