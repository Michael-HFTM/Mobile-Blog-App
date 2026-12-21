// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Blog App';

  @override
  String get blogs => 'Blogs';

  @override
  String get homeTitle => 'Blog';

  @override
  String get newPost => 'New post';

  @override
  String get editPost => 'Edit post';

  @override
  String get settings => 'Settings';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get deletePostTitle => 'Delete post?';

  @override
  String get deletePostMessage => 'This post will be deleted permanently.';

  @override
  String get previousPost => 'Previous post';

  @override
  String get nextPost => 'Next post';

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
  String get like => 'Like';

  @override
  String get unlike => 'Unlike';

  @override
  String count(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String get title => 'Title';

  @override
  String get content => 'Content';

  @override
  String get fieldRequired => 'Must not be empty';

  @override
  String get theme => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get system => 'System';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageEnglish => 'English';

  @override
  String get loadFailed => 'Posts could not be loaded.';

  @override
  String get postLoadFailed => 'This post could not be loaded.';

  @override
  String get retry => 'Try again';

  @override
  String get noPosts => 'No posts yet.';

  @override
  String get actionFailed => 'That didn\'t work. Please try again.';

  @override
  String get loginRequired => 'Please log in to do that.';

  @override
  String get dataSource => 'Data source';

  @override
  String get sampleData => 'Sample data';

  @override
  String get backend => 'Backend';

  @override
  String get sampleDataHint => 'Sample data is reset when the app restarts.';
}
