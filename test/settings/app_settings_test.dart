import 'package:blog_app/settings/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_app.dart';

void main() {
  test('follows the system by default', () async {
    final settings = await testSettings();

    expect(settings.themeMode, ThemeMode.system);
    expect(settings.locale, isNull);
    expect(settings.useBackend, false);
  });

  test('changes are saved and loaded again', () async {
    final settings = await testSettings();
    await settings.setThemeMode(ThemeMode.dark);
    await settings.setLocale(const Locale("en"));
    await settings.setUseBackend(true);

    final reloaded = await AppSettings.load(); // same in-memory storage
    expect(reloaded.themeMode, ThemeMode.dark);
    expect(reloaded.locale, const Locale("en"));
    expect(reloaded.useBackend, true);
  });

  test('null locale goes back to the system language', () async {
    final settings = await testSettings();
    await settings.setLocale(const Locale("de"));
    await settings.setLocale(null);

    expect(settings.locale, isNull);
    expect((await AppSettings.load()).locale, isNull);
  });

  test('listeners are notified on every change', () async {
    final settings = await testSettings();
    var notifications = 0;
    settings.addListener(() => notifications++);

    await settings.setThemeMode(ThemeMode.light);
    await settings.setLocale(const Locale("de"));
    await settings.setUseBackend(true);
    expect(notifications, 3);
  });
}
