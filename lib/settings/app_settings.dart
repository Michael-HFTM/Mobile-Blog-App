import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Theme and language chosen by the user, saved across app starts.
class AppSettings extends ChangeNotifier {
  AppSettings(this._prefs)
    : _themeMode = ThemeMode.values.asNameMap()[_prefs.getString(themeModeKey)] ?? ThemeMode.system,
      _locale = switch (_prefs.getString(localeKey)) {
        final code? => Locale(code),
        null => null,
      };

  static const themeModeKey = "themeMode";
  static const localeKey = "locale";

  /// Loads the saved settings.
  static Future<AppSettings> load() async => AppSettings(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(allowList: {themeModeKey, localeKey}),
    ),
  );

  final SharedPreferencesWithCache _prefs;
  ThemeMode _themeMode;
  Locale? _locale;

  ThemeMode get themeMode => _themeMode;

  /// `null` follows the system language.
  Locale? get locale => _locale;

  Future<void> setThemeMode(ThemeMode themeMode) async {
    _themeMode = themeMode;
    notifyListeners();
    await _prefs.setString(themeModeKey, themeMode.name);
  }

  Future<void> setLocale(Locale? locale) async {
    _locale = locale;
    notifyListeners();
    if (locale == null) {
      await _prefs.remove(localeKey);
    } else {
      await _prefs.setString(localeKey, locale.languageCode);
    }
  }
}
