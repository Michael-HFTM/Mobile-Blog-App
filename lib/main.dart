import 'package:blog_app/data/api_config.dart';
import 'package:blog_app/data/blog_api_data_source.dart';
import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/data/in_memory_blog_data_source.dart';
import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_router.dart';
import 'package:blog_app/router/app_routes.dart';
import 'package:blog_app/settings/app_settings.dart';
import 'package:blog_app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await AppSettings.load();
  runApp(
    MainApp(
      settings: settings,
      sampleRepository: BlogRepository(InMemoryBlogDataSource()),
      // TODO: pass the access token once the Keycloak login is in place
      backendRepository: BlogRepository(
        BlogApiDataSource(client: http.Client(), baseUrl: blogApiUrl),
      ),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({
    super.key,
    required this.settings,
    required this.sampleRepository,
    required this.backendRepository,
  });

  final AppSettings settings;

  /// Used while [AppSettings.useBackend] is off. Kept for the whole run, so changes survive switching.
  final BlogRepository sampleRepository;
  final BlogRepository backendRepository;

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  // one router per app instance, so each widget test starts on the list
  final _router = createRouter();
  late final _blogProvider = BlogProvider(_currentRepository);

  BlogRepository get _currentRepository =>
      widget.settings.useBackend ? widget.backendRepository : widget.sampleRepository;

  @override
  void initState() {
    super.initState();
    widget.settings.addListener(_onSettingsChanged);
  }

  // runs when the user changes a setting, not during build
  void _onSettingsChanged() {
    final repository = _currentRepository;
    if (_blogProvider.isUsing(repository)) return;
    _blogProvider.useRepository(repository);
    // an open post may not exist in the other data source
    _router.go(AppRoutes.home);
  }

  @override
  void dispose() {
    widget.settings.removeListener(_onSettingsChanged);
    _blogProvider.dispose();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // both are created outside the providers, so the providers must not dispose them
        ChangeNotifierProvider.value(value: _blogProvider),
        ChangeNotifierProvider.value(value: widget.settings),
      ],
      child: Consumer<AppSettings>(
        builder: (context, settings, _) => MaterialApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          locale: settings.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: _router,
        ),
      ),
    );
  }
}
