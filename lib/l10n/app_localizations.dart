import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('de'), Locale('en')];

  /// App name shown by the operating system
  ///
  /// In en, this message translates to:
  /// **'Blog App'**
  String get appTitle;

  /// Navigation label for the blog list
  ///
  /// In en, this message translates to:
  /// **'Blogs'**
  String get blogs;

  /// Title of the blog list page
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get homeTitle;

  /// Navigation label and title of the editor for a new post
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPost;

  /// Title of the editor for an existing post
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get editPost;

  /// Navigation label and title of the settings page
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Tooltip of the edit button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Tooltip of the delete button and confirm button of the delete dialog
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Cancel button of a dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button of the editor
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Title of the delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete post?'**
  String get deletePostTitle;

  /// Text of the delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'This post will be deleted permanently.'**
  String get deletePostMessage;

  /// Tooltip of the button that shows the previous post
  ///
  /// In en, this message translates to:
  /// **'Previous post'**
  String get previousPost;

  /// Tooltip of the button that shows the next post
  ///
  /// In en, this message translates to:
  /// **'Next post'**
  String get nextPost;

  /// Position of the shown post in the list, e.g. 2 / 3
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String postPosition(int current, int total);

  /// Author and creation date of a post
  ///
  /// In en, this message translates to:
  /// **'{author} · {date}'**
  String authorAndDate(String author, DateTime date);

  /// Tooltip of the like button
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// Tooltip of the like button when the post is already liked
  ///
  /// In en, this message translates to:
  /// **'Unlike'**
  String get unlike;

  /// A number like the likes or comments of a post, formatted for the language
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String count(int count);

  /// Label of the title field in the editor
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// Label of the content field in the editor
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// Validation error of an empty required field
  ///
  /// In en, this message translates to:
  /// **'Must not be empty'**
  String get fieldRequired;

  /// Section title for light/dark mode in the settings
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Section title for the language in the settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Option to follow the system setting (theme or language)
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// German, always written in German
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageGerman;

  /// English, always written in English
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Shown when the blog list could not be loaded
  ///
  /// In en, this message translates to:
  /// **'Posts could not be loaded.'**
  String get loadFailed;

  /// Shown when the full post could not be loaded
  ///
  /// In en, this message translates to:
  /// **'This post could not be loaded.'**
  String get postLoadFailed;

  /// Button to retry loading
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// Shown when the blog list is empty
  ///
  /// In en, this message translates to:
  /// **'No posts yet.'**
  String get noPosts;

  /// Shown when saving, deleting or liking failed
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Please try again.'**
  String get actionFailed;

  /// Shown when the backend requires a login
  ///
  /// In en, this message translates to:
  /// **'Please log in to do that.'**
  String get loginRequired;

  /// Section title for choosing sample data or the backend
  ///
  /// In en, this message translates to:
  /// **'Data source'**
  String get dataSource;

  /// Data source option: sample blogs kept in the app
  ///
  /// In en, this message translates to:
  /// **'Sample data'**
  String get sampleData;

  /// Data source option: the blog backend
  ///
  /// In en, this message translates to:
  /// **'Backend'**
  String get backend;

  /// Hint below the data source option
  ///
  /// In en, this message translates to:
  /// **'Sample data is reset when the app restarts.'**
  String get sampleDataHint;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
