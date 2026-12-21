import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/models/blog.dart';
import 'package:blog_app/models/blog_entry.dart';
import 'package:material_ui/material_ui.dart';

class BlogProvider extends ChangeNotifier {
  BlogProvider(this._repository) {
    loadBlogs();
  }

  BlogRepository _repository;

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

  bool isUsing(BlogRepository repository) => identical(repository, _repository);

  /// Switches to another data source, e.g. sample data or backend, and loads its blogs.
  Future<void> useRepository(BlogRepository repository) async {
    if (isUsing(repository)) return;
    _repository = repository;
    _blogs = [];
    _entries.clear();
    _error = null;
    await loadBlogs();
  }

  Future<void> loadBlogs() async {
    _isLoading = true;
    notifyListeners();

    final repository = _repository;
    try {
      final blogs = await repository.getBlogs();
      if (!isUsing(repository)) return; // switched meanwhile, result is outdated
      _blogs = blogs;
      _error = null;
    } catch (e) {
      if (!isUsing(repository)) return;
      _error = e; // keep the old list, the UI shows the error
    }
    _isLoading = false;
    notifyListeners();
  }

  /// Loads the full post. Errors are passed on to the caller.
  Future<void> loadEntry(int id) async {
    final repository = _repository;
    final entry = await repository.getBlog(id);
    if (!isUsing(repository)) return;
    _entries[id] = entry;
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
