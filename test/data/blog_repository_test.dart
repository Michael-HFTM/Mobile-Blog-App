import 'package:blog_app/data/blog_data_source.dart';
import 'package:blog_app/data/blog_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../test_data.dart';

class MockBlogDataSource extends Mock implements BlogDataSource {}

void main() {
  late MockBlogDataSource dataSource;
  late BlogRepository repository;

  setUp(() {
    dataSource = MockBlogDataSource();
    repository = BlogRepository(dataSource);
  });

  test('getBlogs returns the blogs of the data source', () async {
    final blogs = [testBlog(id: 1), testBlog(id: 2)];
    when(() => dataSource.fetchBlogs()).thenAnswer((_) async => blogs);

    expect(await repository.getBlogs(), blogs);
  });

  test('getBlog returns the full entry of the data source', () async {
    final entry = testEntry(id: 5);
    when(() => dataSource.fetchBlog(5)).thenAnswer((_) async => entry);

    expect(await repository.getBlog(5), entry);
  });

  test('addBlog creates the blog in the data source', () async {
    when(
      () => dataSource.createBlog(
        title: any(named: "title"),
        content: any(named: "content"),
      ),
    ).thenAnswer((_) async {});

    await repository.addBlog(title: "Neu", content: "Hallo");
    verify(() => dataSource.createBlog(title: "Neu", content: "Hallo")).called(1);
  });

  test('updateBlog updates the blog in the data source', () async {
    when(
      () => dataSource.updateBlog(
        any(),
        title: any(named: "title"),
        content: any(named: "content"),
      ),
    ).thenAnswer((_) async {});

    await repository.updateBlog(id: 3, title: "Neu", content: "Hallo");
    verify(() => dataSource.updateBlog(3, title: "Neu", content: "Hallo")).called(1);
  });

  test('deleteBlog deletes the blog in the data source', () async {
    when(() => dataSource.deleteBlog(any())).thenAnswer((_) async {});

    await repository.deleteBlog(3);
    verify(() => dataSource.deleteBlog(3)).called(1);
  });

  test('toggleLike likes a blog that is not liked yet and vice versa', () async {
    when(() => dataSource.setLiked(any(), liked: any(named: "liked"))).thenAnswer((_) async {});

    await repository.toggleLike(testBlog(id: 1, likedByMe: false));
    verify(() => dataSource.setLiked(1, liked: true)).called(1);

    await repository.toggleLike(testBlog(id: 2, likedByMe: true));
    verify(() => dataSource.setLiked(2, liked: false)).called(1);
  });
}
