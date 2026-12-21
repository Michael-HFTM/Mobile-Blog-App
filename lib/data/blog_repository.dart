import 'package:blog_app/data/sample_blogs.dart';
import 'package:blog_app/models/blog.dart';

// TODO: load and save via the backend instead of keeping the blogs in memory
class BlogRepository {
  BlogRepository._();

  static final instance = BlogRepository._();

  final _blogs = [...sampleBlogs];

  Future<List<Blog>> getBlogs() async => List.of(_blogs);

  Future<void> addBlog({required String title, required String content}) async {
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

  Future<void> updateBlog({required int id, required String title, required String content}) async {
    final i = _blogs.indexWhere((b) => b.id == id);
    _blogs[i] = _blogs[i].copyWith(title: title, contentPreview: content);
  }

  Future<void> toggleLike(int id) async {
    final i = _blogs.indexWhere((b) => b.id == id);
    final blog = _blogs[i];
    _blogs[i] = blog.copyWith(
      likedByMe: !blog.likedByMe,
      likes: blog.likes + (blog.likedByMe ? -1 : 1),
    );
  }
}
