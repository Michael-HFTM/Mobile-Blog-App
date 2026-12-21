import 'package:blog_app/models/blog.dart';

/// Where the blogs come from: kept in memory for now, the blog backend later.
abstract interface class BlogDataSource {
  Future<List<Blog>> fetchBlogs();

  Future<void> createBlog({required String title, required String content});

  Future<void> updateBlog(int id, {required String title, required String content});

  Future<void> deleteBlog(int id);

  Future<void> setLiked(int id, {required bool liked});
}
