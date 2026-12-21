import 'package:blog_app/data/blog_data_source.dart';
import 'package:blog_app/data/sample_blogs.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';

/// Keeps the blogs in memory, starting with [sampleBlogs] unless other blogs are given.
class InMemoryBlogDataSource implements BlogDataSource {
  InMemoryBlogDataSource([List<Blog>? blogs]) : _blogs = [...(blogs ?? sampleBlogs)];

  final List<Blog> _blogs;

  @override
  Future<List<Blog>> fetchBlogs() async => List.of(_blogs);

  /// The content is the preview, because the in-memory blogs only keep that.
  @override
  Future<BlogEntry> fetchBlog(int id) async {
    final blog = _blogs[_indexOf(id)];
    return BlogEntry(
      id: blog.id,
      title: blog.title,
      content: blog.contentPreview,
      author: blog.author,
      createdAt: blog.createdAt,
    );
  }

  @override
  Future<void> createBlog({required String title, required String content}) async {
    _blogs.add(
      Blog(
        id: _blogs.isEmpty ? 1 : _blogs.last.id + 1,
        title: title,
        contentPreview: content,
        author: "michael-hftm", // TODO: use the logged-in user
        createdAt: DateTime.now(),
        likes: 0,
        comments: 0,
        likedByMe: false,
      ),
    );
  }

  @override
  Future<void> updateBlog(int id, {required String title, required String content}) async {
    final i = _indexOf(id);
    _blogs[i] = _blogs[i].copyWith(title: title, contentPreview: content);
  }

  @override
  Future<void> deleteBlog(int id) async {
    _blogs.removeAt(_indexOf(id));
  }

  @override
  Future<void> setLiked(int id, {required bool liked}) async {
    final i = _indexOf(id);
    final blog = _blogs[i];
    if (blog.likedByMe == liked) return;
    _blogs[i] = blog.copyWith(likedByMe: liked, likes: blog.likes + (liked ? 1 : -1));
  }

  int _indexOf(int id) {
    final i = _blogs.indexWhere((b) => b.id == id);
    if (i == -1) throw ArgumentError.value(id, "id", "No blog with this id");
    return i;
  }
}
