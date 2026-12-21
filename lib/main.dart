import 'package:blog_app/data/api_config.dart';
import 'package:blog_app/data/blog_api_data_source.dart';
import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/l10n/app_localizations.dart';
import 'package:blog_app/providers/blog_provider.dart';
import 'package:blog_app/router/app_router.dart';
import 'package:blog_app/settings/app_settings.dart';
import 'package:blog_app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await AppSettings.load();
  // TODO: pass the access token once the Keycloak login is in place
  final repository = BlogRepository(BlogApiDataSource(client: http.Client(), baseUrl: blogApiUrl));
  runApp(MainApp(settings: settings, repository: repository));
}

class MainApp extends StatefulWidget {
  const MainApp({super.key, required this.settings, required this.repository});

  final AppSettings settings;
  final BlogRepository repository;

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
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BlogProvider(widget.repository)),
        // created outside, so the provider must not dispose it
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
