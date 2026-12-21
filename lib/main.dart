import 'package:blog_app/router/app_router.dart';
import 'package:blog_app/theme/app_theme.dart';
import 'package:blog_app/theme/theme_mode_scope.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // one router per app instance, so each widget test starts on the list
  final _router = createRouter();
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
    return ThemeModeScope(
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
    );
  }
}
