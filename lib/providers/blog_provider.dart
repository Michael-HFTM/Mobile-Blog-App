import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
import 'package:material_ui/material_ui.dart';

class BlogProvider extends ChangeNotifier {
  BlogProvider(this._repository) {
    loadBlogs();
  }

  final BlogRepository _repository;

  bool _isLoading = false;
  List<Blog> _blogs = [];

  bool get isLoading => _isLoading;
  List<Blog> get blogs => _blogs;

  Future<void> loadBlogs() async {
    _isLoading = true;
    notifyListeners();

    _blogs = await _repository.getBlogs();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addBlog({required String title, required String content}) async {
    await _repository.addBlog(title: title, content: content);
    await loadBlogs();
  }

  Future<void> updateBlog(Blog blog, {required String title, required String content}) async {
    await _repository.updateBlog(id: blog.id, title: title, content: content);
    await loadBlogs();
  }

  Future<void> deleteBlog(Blog blog) async {
    await _repository.deleteBlog(blog.id);
    await loadBlogs();
  }

  Future<void> toggleLike(Blog blog) async {
    await _repository.toggleLike(blog);
    await loadBlogs();
  }
}
