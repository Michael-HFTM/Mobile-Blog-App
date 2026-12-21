import 'package:blog_app/data/blog_api_exception.dart';
import 'package:blog_app/data/blog_data_source.dart';
import 'package:blog_app/data/blog_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../test_app.dart';
import '../test_data.dart';

class MockBlogDataSource extends Mock implements BlogDataSource {}

/// Loading, errors and full posts as they come from the backend.
void main() {
  late MockBlogDataSource dataSource;

  setUp(() {
    dataSource = MockBlogDataSource();
    when(() => dataSource.fetchBlogs()).thenAnswer((_) async => [testBlog(id: 1, title: "Erster")]);
    when(() => dataSource.fetchBlog(1)).thenAnswer((_) async => testEntry(id: 1));
  });

  Future<void> pump(WidgetTester tester) => pumpApp(tester, repository: BlogRepository(dataSource));

  Future<void> openDetail(WidgetTester tester) async {
    await pump(tester);
    await tester.tap(find.text("Erster"));
    await tester.pumpAndSettle();
  }

  group('list', () {
    testWidgets('shows an error with retry when loading fails', (tester) async {
      when(() => dataSource.fetchBlogs()).thenThrow(BlogApiException(500));
      await pump(tester);
      expect(find.text("Die Beiträge konnten nicht geladen werden."), findsOneWidget);

      when(() => dataSource.fetchBlogs()).thenAnswer((_) async => [testBlog(title: "Erster")]);
      await tester.tap(find.text("Erneut versuchen"));
      await tester.pumpAndSettle();
      expect(find.text("Erster"), findsOneWidget);
    });

    testWidgets('says so when there are no posts', (tester) async {
      when(() => dataSource.fetchBlogs()).thenAnswer((_) async => []);
      await pump(tester);
      expect(find.text("Noch keine Beiträge."), findsOneWidget);
    });

    testWidgets('a failed refresh keeps the list and shows a message', (tester) async {
      await pump(tester);
      when(() => dataSource.fetchBlogs()).thenThrow(BlogApiException(503));

      await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();
      expect(find.text("Erster"), findsOneWidget);
      expect(find.text("Die Beiträge konnten nicht geladen werden."), findsOneWidget);
    });

    testWidgets('liking without login asks to log in', (tester) async {
      when(() => dataSource.setLiked(any(), liked: any(named: "liked")))
          .thenThrow(BlogApiException(401));
      await pump(tester);

      await tester.tap(find.byTooltip("Gefällt mir"));
      await tester.pumpAndSettle();
      expect(find.text("Dafür musst du angemeldet sein."), findsOneWidget);
    });
  });

  group('detail', () {
    testWidgets('shows the full content instead of the preview', (tester) async {
      await openDetail(tester);
      expect(find.text("Der ganze Text"), findsOneWidget);
    });

    testWidgets('shows an error with retry when the post cannot be loaded', (tester) async {
      when(() => dataSource.fetchBlog(1)).thenThrow(BlogApiException(500));
      await openDetail(tester);
      expect(find.text("Dieser Beitrag konnte nicht geladen werden."), findsOneWidget);

      when(() => dataSource.fetchBlog(1)).thenAnswer((_) async => testEntry(id: 1));
      await tester.tap(find.text("Erneut versuchen"));
      await tester.pumpAndSettle();
      expect(find.text("Der ganze Text"), findsOneWidget);
    });

    testWidgets('a failed delete shows a message and keeps the post', (tester) async {
      when(() => dataSource.deleteBlog(1)).thenThrow(BlogApiException(500));
      await openDetail(tester);

      await tester.tap(find.byTooltip("Löschen"));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, "Löschen"));
      await tester.pumpAndSettle();
      expect(find.text("Das hat nicht geklappt. Bitte versuche es nochmal."), findsOneWidget);
      expect(find.text("Erster"), findsOneWidget);
    });
  });

  group('editor', () {
    Future<void> openEditor(WidgetTester tester) async {
      await openDetail(tester);
      await tester.tap(find.byTooltip("Bearbeiten"));
      await tester.pumpAndSettle();
    }

    testWidgets('edits the full content', (tester) async {
      await openEditor(tester);
      expect(find.widgetWithText(TextFormField, "Der ganze Text"), findsOneWidget);
    });

    testWidgets('a failed save stays in the editor and shows a message', (tester) async {
      when(
        () => dataSource.updateBlog(
          any(),
          title: any(named: "title"),
          content: any(named: "content"),
        ),
      ).thenThrow(BlogApiException(401));
      await openEditor(tester);

      await tester.tap(find.text("Speichern"));
      await tester.pumpAndSettle();
      expect(find.text("Beitrag bearbeiten"), findsOneWidget);
      expect(find.text("Dafür musst du angemeldet sein."), findsOneWidget);
    });
  });
}
