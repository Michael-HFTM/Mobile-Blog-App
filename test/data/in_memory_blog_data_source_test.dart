import 'package:blog_app/data/in_memory_blog_data_source.dart';
import 'package:blog_app/data/sample_blogs.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test_data.dart';

void main() {
  test('starts with the sample blogs by default', () async {
    final blogs = await InMemoryBlogDataSource().fetchBlogs();
    expect(blogs.map((b) => b.id), sampleBlogs.map((b) => b.id));
  });

  test('fetchBlogs returns a copy', () async {
    final dataSource = InMemoryBlogDataSource([testBlog()]);
    (await dataSource.fetchBlogs()).clear();
    expect(await dataSource.fetchBlogs(), hasLength(1));
  });

  test('fetchBlog returns the entry with the preview as content', () async {
    final entry = await InMemoryBlogDataSource([testBlog(id: 4, title: "Vier")]).fetchBlog(4);
    expect(entry.id, 4);
    expect(entry.title, "Vier");
    expect(entry.content, "Inhalt");
  });

  test('createBlog appends a blog with the next id', () async {
    final dataSource = InMemoryBlogDataSource([testBlog(id: 7)]);
    await dataSource.createBlog(title: "Neu", content: "Hallo");

    final created = (await dataSource.fetchBlogs()).last;
    expect(created.id, 8);
    expect(created.title, "Neu");
    expect(created.contentPreview, "Hallo");
    expect(created.likes, 0);
    expect(created.likedByMe, false);
  });

  test('createBlog starts with id 1 when empty', () async {
    final dataSource = InMemoryBlogDataSource([]);
    await dataSource.createBlog(title: "Erster", content: "Inhalt");
    expect((await dataSource.fetchBlogs()).single.id, 1);
  });

  test('updateBlog changes title and content', () async {
    final dataSource = InMemoryBlogDataSource([testBlog(id: 1)]);
    await dataSource.updateBlog(1, title: "Neu", content: "Neuer Inhalt");

    final blog = (await dataSource.fetchBlogs()).single;
    expect(blog.title, "Neu");
    expect(blog.contentPreview, "Neuer Inhalt");
  });

  test('deleteBlog removes the blog', () async {
    final dataSource = InMemoryBlogDataSource([testBlog(id: 1), testBlog(id: 2)]);
    await dataSource.deleteBlog(1);
    expect((await dataSource.fetchBlogs()).map((b) => b.id), [2]);
  });

  test('setLiked adds and removes a like only once', () async {
    final dataSource = InMemoryBlogDataSource([testBlog(id: 1, likes: 4)]);

    await dataSource.setLiked(1, liked: true);
    await dataSource.setLiked(1, liked: true);
    var blog = (await dataSource.fetchBlogs()).single;
    expect(blog.likes, 5);
    expect(blog.likedByMe, true);

    await dataSource.setLiked(1, liked: false);
    blog = (await dataSource.fetchBlogs()).single;
    expect(blog.likes, 4);
    expect(blog.likedByMe, false);
  });

  test('unknown id throws', () async {
    final dataSource = InMemoryBlogDataSource([]);
    expect(() => dataSource.updateBlog(99, title: "x", content: "y"), throwsArgumentError);
    expect(() => dataSource.setLiked(99, liked: true), throwsArgumentError);
    expect(() => dataSource.deleteBlog(99), throwsArgumentError);
    expect(() => dataSource.fetchBlog(99), throwsArgumentError);
  });
}
