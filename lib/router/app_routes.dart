class AppRoutes {
  static const String home = '/';
  static const String create = '/create';
  static const String settings = '/settings';

  static const String blogDetail = 'blog/:id';
  static const String blogEdit = 'edit';

  static String toBlogDetail(int id) => '/blog/$id';
  static String toBlogEdit(int id) => '/blog/$id/edit';
}
