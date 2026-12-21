// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Blog App';

  @override
  String get blogs => 'Blogs';

  @override
  String get homeTitle => 'Blog';

  @override
  String get newPost => 'Neuer Beitrag';

  @override
  String get editPost => 'Beitrag bearbeiten';

  @override
  String get settings => 'Einstellungen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get deletePostTitle => 'Beitrag löschen?';

  @override
  String get deletePostMessage => 'Dieser Beitrag wird endgültig gelöscht.';

  @override
  String get previousPost => 'Vorheriger Beitrag';

  @override
  String get nextPost => 'Nächster Beitrag';

  @override
  String postPosition(int current, int total) {
    final intl.NumberFormat currentNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$currentString / $totalString';
  }

  @override
  String authorAndDate(String author, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$author · $dateString';
  }

  @override
  String get like => 'Gefällt mir';

  @override
  String get unlike => 'Gefällt mir nicht mehr';

  @override
  String count(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String get title => 'Titel';

  @override
  String get content => 'Inhalt';

  @override
  String get fieldRequired => 'Darf nicht leer sein';

  @override
  String get theme => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get language => 'Sprache';

  @override
  String get system => 'System';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageEnglish => 'English';

  @override
  String get loadFailed => 'Die Beiträge konnten nicht geladen werden.';

  @override
  String get postLoadFailed => 'Dieser Beitrag konnte nicht geladen werden.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get noPosts => 'Noch keine Beiträge.';

  @override
  String get actionFailed => 'Das hat nicht geklappt. Bitte versuche es nochmal.';

  @override
  String get loginRequired => 'Dafür musst du angemeldet sein.';

  @override
  String get dataSource => 'Datenquelle';

  @override
  String get sampleData => 'Beispieldaten';

  @override
  String get backend => 'Backend';

  @override
  String get sampleDataHint => 'Beispieldaten werden beim Neustart der App zurückgesetzt.';
}
