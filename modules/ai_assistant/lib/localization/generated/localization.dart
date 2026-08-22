// ignore_for_file: always_use_package_imports
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'localization_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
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
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @voiceAssistant.
  ///
  /// In en, this message translates to:
  /// **'Voice Assistant'**
  String get voiceAssistant;

  /// No description provided for @tryToSay.
  ///
  /// In en, this message translates to:
  /// **'Try to say your command within 1 minute'**
  String get tryToSay;

  /// No description provided for @eventExample1.
  ///
  /// In en, this message translates to:
  /// **'Create an event for my university project ending on March 12, 2025, at 12:30 PM.'**
  String get eventExample1;

  /// No description provided for @eventExample2.
  ///
  /// In en, this message translates to:
  /// **'I want to create an event called \\\'University Project\\\' with the deadline set to March 12, 2025, at 12:30 PM.'**
  String get eventExample2;

  /// No description provided for @activityExample1.
  ///
  /// In en, this message translates to:
  /// **'Add an activity called \'Prepare slides\' to my \'University Project\' event.'**
  String get activityExample1;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @askSomething.
  ///
  /// In en, this message translates to:
  /// **'Ask something...'**
  String get askSomething;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @requestSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your request created successfully'**
  String get requestSuccess;

  /// No description provided for @failedCreate.
  ///
  /// In en, this message translates to:
  /// **'Failed to create your request'**
  String get failedCreate;

  /// No description provided for @whatsTheTaskYouWantDaisyAddTask.
  ///
  /// In en, this message translates to:
  /// **'What would you like Daisy to help with?'**
  String get whatsTheTaskYouWantDaisyAddTask;

  /// No description provided for @typeHere.
  ///
  /// In en, this message translates to:
  /// **'Type here…'**
  String get typeHere;

  /// No description provided for @daisyAI.
  ///
  /// In en, this message translates to:
  /// **'Daisy AI'**
  String get daisyAI;

  /// No description provided for @aiLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used up your free AI'**
  String get aiLimitTitle;

  /// No description provided for @aiLimitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Daisy needs a Pro plan to keep going'**
  String get aiLimitSubtitle;

  /// No description provided for @aiLimitDescription.
  ///
  /// In en, this message translates to:
  /// **'Your free AI requests for this period are done. Go Pro for unlimited voice and text requests — or come back when your limit resets.'**
  String get aiLimitDescription;

  /// No description provided for @aiLimitUpgradeCta.
  ///
  /// In en, this message translates to:
  /// **'Go Pro'**
  String get aiLimitUpgradeCta;

  /// No description provided for @aiLimitDismiss.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get aiLimitDismiss;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return L10nEn();
  }

  throw FlutterError(
      'L10n.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
