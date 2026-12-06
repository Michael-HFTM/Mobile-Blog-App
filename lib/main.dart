import 'package:blog_app/router/app_router.dart';
import 'package:blog_app/theme/app_theme.dart';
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

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Blog App", // web tab title and Android task switcher
      theme: AppTheme.light,
      darkTheme: AppTheme.dark, // follows the system setting (ThemeMode.system)
      routerConfig: _router,
    );
  }
}
