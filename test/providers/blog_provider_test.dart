import 'dart:async';

import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../test_data.dart';

class MockBlogRepository extends Mock implements BlogRepository {}

void main() {
  late MockBlogRepository repository;

  setUpAll(() => registerFallbackValue(testBlog()));

  setUp(() {
    repository = MockBlogRepository();
    when(() => repository.getBlogs()).thenAnswer((_) async => [testBlog(id: 1)]);
  });

  /// Creates the provider and waits for the initial load.
  Future<BlogProvider> loadedProvider() async {
    final provider = BlogProvider(repository);
    await untilCalled(() => repository.getBlogs());
    await pumpEventQueue();
    return provider;
  }

  test('loads the blogs on creation', () async {
    final provider = await loadedProvider();

    expect(provider.blogs.map((b) => b.id), [1]);
    expect(provider.isLoading, false);
  });

  test('isLoading is true while loading and listeners are notified', () async {
    final completer = Completer<List<Blog>>();
    when(() => repository.getBlogs()).thenAnswer((_) => completer.future);

    final provider = BlogProvider(repository);
    var notifications = 0;
    provider.addListener(() => notifications++);
    expect(provider.isLoading, true);

    completer.complete([testBlog(id: 1), testBlog(id: 2)]);
    await pumpEventQueue();
    expect(provider.isLoading, false);
    expect(provider.blogs, hasLength(2));
    expect(notifications, 1);
  });

  test('addBlog adds via the repository and reloads', () async {
    when(
      () => repository.addBlog(
        title: any(named: "title"),
        content: any(named: "content"),
      ),
    ).thenAnswer((_) async {});
    final provider = await loadedProvider();
    when(() => repository.getBlogs()).thenAnswer((_) async => [testBlog(id: 1), testBlog(id: 2)]);

    await provider.addBlog(title: "Neu", content: "Hallo");

    verify(() => repository.addBlog(title: "Neu", content: "Hallo")).called(1);
    expect(provider.blogs, hasLength(2));
  });

  test('updateBlog updates via the repository and reloads', () async {
    when(
      () => repository.updateBlog(
        id: any(named: "id"),
        title: any(named: "title"),
        content: any(named: "content"),
      ),
    ).thenAnswer((_) async {});
    final provider = await loadedProvider();
    when(() => repository.getBlogs()).thenAnswer((_) async => [testBlog(id: 1, title: "Neu")]);

    await provider.updateBlog(provider.blogs.single, title: "Neu", content: "Hallo");

    verify(() => repository.updateBlog(id: 1, title: "Neu", content: "Hallo")).called(1);
    expect(provider.blogs.single.title, "Neu");
  });

  test('deleteBlog deletes via the repository and reloads', () async {
    when(() => repository.deleteBlog(any())).thenAnswer((_) async {});
    final provider = await loadedProvider();
    when(() => repository.getBlogs()).thenAnswer((_) async => []);

    await provider.deleteBlog(provider.blogs.single);

    verify(() => repository.deleteBlog(1)).called(1);
    expect(provider.blogs, isEmpty);
  });

  test('toggleLike toggles via the repository and reloads', () async {
    when(() => repository.toggleLike(any())).thenAnswer((_) async {});
    final provider = await loadedProvider();
    when(() => repository.getBlogs())
        .thenAnswer((_) async => [testBlog(id: 1, likes: 1, likedByMe: true)]);

    final blog = provider.blogs.single;
    await provider.toggleLike(blog);

    verify(() => repository.toggleLike(blog)).called(1);
    expect(provider.blogs.single.likedByMe, true);
  });

  test('a failed load keeps the old list and reports the error', () async {
    final provider = await loadedProvider();
    final error = Exception("offline");
    when(() => repository.getBlogs()).thenThrow(error);

    await provider.loadBlogs();
    expect(provider.error, error);
    expect(provider.isLoading, false);
    expect(provider.blogs, hasLength(1));

    when(() => repository.getBlogs()).thenAnswer((_) async => []);
    await provider.loadBlogs();
    expect(provider.error, isNull);
  });

  test('loadEntry keeps the full post until it is changed or deleted', () async {
    when(() => repository.getBlog(1)).thenAnswer((_) async => testEntry(id: 1));
    when(
      () => repository.updateBlog(
        id: any(named: "id"),
        title: any(named: "title"),
        content: any(named: "content"),
      ),
    ).thenAnswer((_) async {});
    when(() => repository.deleteBlog(any())).thenAnswer((_) async {});
    final provider = await loadedProvider();
    expect(provider.entry(1), isNull);

    await provider.loadEntry(1);
    expect(provider.entry(1)?.content, "Der ganze Text");

    await provider.updateBlog(testBlog(id: 1), title: "Neu", content: "Neu");
    expect(provider.entry(1), isNull); // outdated, loaded again when needed

    await provider.loadEntry(1);
    await provider.deleteBlog(testBlog(id: 1));
    expect(provider.entry(1), isNull);
  });

  test('failed changes are passed on and do not reload', () async {
    when(
      () => repository.addBlog(
        title: any(named: "title"),
        content: any(named: "content"),
      ),
    ).thenThrow(Exception("401"));
    final provider = await loadedProvider();
    clearInteractions(repository);

    await expectLater(provider.addBlog(title: "Neu", content: "Hallo"), throwsException);
    verifyNever(() => repository.getBlogs());
  });

  test('useRepository switches the data source and loads its blogs', () async {
    when(() => repository.getBlog(1)).thenAnswer((_) async => testEntry(id: 1));
    final provider = await loadedProvider();
    await provider.loadEntry(1);
    final other = MockBlogRepository();
    when(() => other.getBlogs()).thenAnswer((_) async => [testBlog(id: 7)]);

    expect(provider.isUsing(repository), true);
    await provider.useRepository(other);

    expect(provider.isUsing(other), true);
    expect(provider.blogs.single.id, 7);
    expect(provider.entry(1), isNull); // belonged to the old data source

    clearInteractions(other);
    await provider.useRepository(other); // same one again: nothing to do
    verifyNever(() => other.getBlogs());
  });

  test('results of the old data source are ignored after switching', () async {
    final provider = await loadedProvider();
    final slowBlogs = Completer<List<Blog>>();
    final slowEntry = Completer<BlogEntry>();
    final slowError = Completer<List<Blog>>();
    when(() => repository.getBlogs()).thenAnswer((_) => slowBlogs.future);
    when(() => repository.getBlog(1)).thenAnswer((_) => slowEntry.future);
    final other = MockBlogRepository();
    when(() => other.getBlogs()).thenAnswer((_) async => [testBlog(id: 7)]);

    final oldLoad = provider.loadBlogs();
    final oldEntry = provider.loadEntry(1);
    await provider.useRepository(other);
    slowBlogs.complete([testBlog(id: 1)]);
    slowEntry.complete(testEntry(id: 1));
    await oldLoad;
    await oldEntry;

    expect(provider.blogs.single.id, 7);
    expect(provider.entry(1), isNull);

    // a failing load of the old data source is ignored as well
    when(() => other.getBlogs()).thenAnswer((_) => slowError.future);
    final failing = provider.loadBlogs();
    await provider.useRepository(repository);
    when(() => repository.getBlogs()).thenAnswer((_) async => [testBlog(id: 1)]);
    await provider.loadBlogs();
    slowError.completeError(Exception("offline"));
    await failing;
    expect(provider.error, isNull);
  });
}
