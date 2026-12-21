import 'dart:async';

import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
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
}
