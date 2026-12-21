import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/data/in_memory_blog_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';
import '../test_data.dart';

void main() {
  testWidgets('like and unlike a blog in the list', (tester) async {
    await pumpApp(tester);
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

    final repository = BlogRepository(InMemoryBlogDataSource());
    await pumpApp(tester, repository: repository);

    await repository.addBlog(title: "Von aussen", content: "Inhalt");
    expect(find.text("Von aussen"), findsNothing);

    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text("Von aussen"), findsOneWidget);
  });

  for (final (locale, texts) in [
    (
      const Locale("de"),
      (
        nav: ["Blogs", "Neuer Beitrag", "Einstellungen"],
        meta: "michael-hftm · 20.9.2026",
        likes: "1.234",
      ),
    ),
    (
      const Locale("en"),
      (nav: ["Blogs", "New post", "Settings"], meta: "michael-hftm · 9/20/2026", likes: "1,234"),
    ),
  ]) {
    testWidgets('list shows texts, date and numbers in $locale', (tester) async {
      final repository = BlogRepository(InMemoryBlogDataSource([testBlog(likes: 1234)]));
      await pumpApp(tester, locale: locale, repository: repository);

      expect(find.text("Blog"), findsOneWidget);
      for (final label in texts.nav) {
        expect(find.text(label), findsOneWidget);
      }
      expect(find.text(texts.meta), findsOneWidget);
      expect(find.text(texts.likes), findsOneWidget);
    });
  }
}
