class AppRoutes {
  // Top-level routes (absolute paths)
  static const String home = '/';
  static const String create = '/create';
  static const String settings = '/settings';

  // Sub-routes (relative paths)
  static const String blogDetail = 'blog/:id';
  static const String blogEdit = 'edit';

  // Helpers for navigation with a concrete id
  static String toBlogDetail(int id) => '/blog/$id';
  static String toBlogEdit(int id) => '/blog/$id/edit';
}
