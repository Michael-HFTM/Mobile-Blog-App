import 'package:blog_app/data/blog_repository.dart';
import 'package:blog_app/data/in_memory_blog_data_source.dart';
import 'package:blog_app/main.dart';
import 'package:blog_app/settings/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Empty, in-memory storage instead of the device's preferences.
Future<AppSettings> testSettings() {
  SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
  return AppSettings.load();
}

/// Starts the app in [locale] with fresh settings and waits until the blogs are shown.
/// The app starts with [repository] (default: the sample blogs) and switches to
/// [backendRepository] (default: no blogs) in the settings. Tests never use the network.
Future<AppSettings> pumpApp(
  WidgetTester tester, {
  Locale locale = const Locale("de"),
  BlogRepository? repository,
  BlogRepository? backendRepository,
}) async {
  final settings = await testSettings();
  await settings.setLocale(locale);
  await tester.pumpWidget(
    MainApp(
      settings: settings,
      sampleRepository: repository ?? BlogRepository(InMemoryBlogDataSource()),
      backendRepository: backendRepository ?? BlogRepository(InMemoryBlogDataSource([])),
    ),
  );
  await tester.pumpAndSettle();
  return settings;
}
