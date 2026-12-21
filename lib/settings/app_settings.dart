import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Theme, language and data source chosen by the user, saved across app starts.
class AppSettings extends ChangeNotifier {
  AppSettings(this._prefs)
    : _themeMode = ThemeMode.values.asNameMap()[_prefs.getString(themeModeKey)] ?? ThemeMode.system,
      _locale = switch (_prefs.getString(localeKey)) {
        final code? => Locale(code),
        null => null,
      },
      _useBackend = _prefs.getBool(useBackendKey) ?? false;

  static const themeModeKey = "themeMode";
  static const localeKey = "locale";
  static const useBackendKey = "useBackend";

  /// Loads the saved settings.
  static Future<AppSettings> load() async => AppSettings(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {themeModeKey, localeKey, useBackendKey},
      ),
    ),
  );

  final SharedPreferencesWithCache _prefs;
  ThemeMode _themeMode;
  Locale? _locale;
  bool _useBackend;

  ThemeMode get themeMode => _themeMode;

  /// `null` follows the system language.
  Locale? get locale => _locale;

  /// `true` loads the blogs from the backend, `false` uses the sample blogs in memory.
  bool get useBackend => _useBackend;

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

  Future<void> setUseBackend(bool useBackend) async {
    _useBackend = useBackend;
    notifyListeners();
    await _prefs.setBool(useBackendKey, useBackend);
  }
}
