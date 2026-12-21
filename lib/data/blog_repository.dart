import 'package:blog_app/data/blog_data_source.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';

/// Single access point for blog data. The UI and state never talk to a [BlogDataSource] directly.
class BlogRepository {
  BlogRepository(this._dataSource);

  final BlogDataSource _dataSource;

  Future<List<Blog>> getBlogs() => _dataSource.fetchBlogs();

  Future<BlogEntry> getBlog(int id) => _dataSource.fetchBlog(id);

  Future<void> addBlog({required String title, required String content}) =>
      _dataSource.createBlog(title: title, content: content);

  Future<void> updateBlog({required int id, required String title, required String content}) =>
      _dataSource.updateBlog(id, title: title, content: content);

  Future<void> deleteBlog(int id) => _dataSource.deleteBlog(id);

  Future<void> toggleLike(Blog blog) => _dataSource.setLiked(blog.id, liked: !blog.likedByMe);
}
