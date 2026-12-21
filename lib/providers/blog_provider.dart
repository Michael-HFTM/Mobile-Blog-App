import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';
import 'package:material_ui/material_ui.dart';

class BlogProvider extends ChangeNotifier {
  BlogProvider(this._repository) {
    loadBlogs();
  }

  final BlogRepository _repository;

  bool _isLoading = false;
  Object? _error;
  List<Blog> _blogs = [];
  final _entries = <int, BlogEntry>{};

  bool get isLoading => _isLoading;

  /// Why the last [loadBlogs] failed, `null` if it worked.
  Object? get error => _error;

  List<Blog> get blogs => _blogs;

  /// The full post once [loadEntry] has loaded it.
  BlogEntry? entry(int id) => _entries[id];

  Future<void> loadBlogs() async {
    _isLoading = true;
    notifyListeners();

    try {
      _blogs = await _repository.getBlogs();
      _error = null;
    } catch (e) {
      _error = e; // keep the old list, the UI shows the error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Loads the full post. Errors are passed on to the caller.
  Future<void> loadEntry(int id) async {
    _entries[id] = await _repository.getBlog(id);
    notifyListeners();
  }

  // Changes pass errors on to the UI, which shows them where the user acted.

  Future<void> addBlog({required String title, required String content}) async {
    await _repository.addBlog(title: title, content: content);
    await loadBlogs();
  }

  Future<void> updateBlog(Blog blog, {required String title, required String content}) async {
    await _repository.updateBlog(id: blog.id, title: title, content: content);
    _entries.remove(blog.id);
    await loadBlogs();
  }

  Future<void> deleteBlog(Blog blog) async {
    await _repository.deleteBlog(blog.id);
    _entries.remove(blog.id);
    await loadBlogs();
  }

  Future<void> toggleLike(Blog blog) async {
    await _repository.toggleLike(blog);
    await loadBlogs();
  }
}
