import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/data/in_memory_blog_data_source.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_router.dart';
import 'package:blog_app/theme/app_theme.dart';
import 'package:blog_app/theme/theme_mode_scope.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key, this.repository});

  /// Defaults to in-memory sample data. Tests can pass their own repository.
  final BlogRepository? repository;

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // one router per app instance, so each widget test starts on the list
  final _router = createRouter();
  late final _repository = widget.repository ?? BlogRepository(InMemoryBlogDataSource());
  // TODO: persist the chosen theme mode
  final _themeMode = ValueNotifier(ThemeMode.system);

  @override
  void dispose() {
    _router.dispose();
    _themeMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BlogProvider(_repository),
      child: ThemeModeScope(
        notifier: _themeMode,
        child: ValueListenableBuilder(
          valueListenable: _themeMode,
          builder: (context, themeMode, _) => MaterialApp.router(
            title: "Blog App",
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            routerConfig: _router,
          ),
        ),
      ),
    );
  }
}
