import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';

/// Where the blogs come from: the blog backend, or memory for tests and offline development.
abstract interface class BlogDataSource {
  Future<List<Blog>> fetchBlogs();

  Future<BlogEntry> fetchBlog(int id);

  Future<void> createBlog({required String title, required String content});

  Future<void> updateBlog(int id, {required String title, required String content});

  Future<void> deleteBlog(int id);

  Future<void> setLiked(int id, {required bool liked});
}
