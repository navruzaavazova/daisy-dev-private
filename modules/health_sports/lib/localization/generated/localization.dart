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

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @timerPerDay.
  ///
  /// In en, this message translates to:
  /// **'Time per day'**
  String get timerPerDay;

  /// No description provided for @todayActivity.
  ///
  /// In en, this message translates to:
  /// **'Today activity'**
  String get todayActivity;

  /// No description provided for @yesterdayActivity.
  ///
  /// In en, this message translates to:
  /// **'Yesterday activity'**
  String get yesterdayActivity;

  /// No description provided for @bm.
  ///
  /// In en, this message translates to:
  /// **'B/M'**
  String get bm;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'STEPS'**
  String get steps;

  /// No description provided for @kcal.
  ///
  /// In en, this message translates to:
  /// **'KCAL'**
  String get kcal;

  /// No description provided for @h.
  ///
  /// In en, this message translates to:
  /// **'H'**
  String get h;

  /// No description provided for @m.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get m;

  /// No description provided for @basicRun.
  ///
  /// In en, this message translates to:
  /// **'Basic run'**
  String get basicRun;

  /// No description provided for @meditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get meditation;

  /// No description provided for @workout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get workout;

  /// No description provided for @walk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get walk;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'START'**
  String get start;

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'END'**
  String get end;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get active;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get total;

  /// No description provided for @km.
  ///
  /// In en, this message translates to:
  /// **'KM'**
  String get km;

  /// No description provided for @addWidget.
  ///
  /// In en, this message translates to:
  /// **'Add widget'**
  String get addWidget;

  /// No description provided for @allHealthRecords.
  ///
  /// In en, this message translates to:
  /// **'All health records'**
  String get allHealthRecords;

  /// No description provided for @noActivities.
  ///
  /// In en, this message translates to:
  /// **'No health records yet'**
  String get noActivities;

  /// No description provided for @createHealthRecord.
  ///
  /// In en, this message translates to:
  /// **'Create your health record'**
  String get createHealthRecord;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @enterUnits.
  ///
  /// In en, this message translates to:
  /// **'Enter units'**
  String get enterUnits;

  /// No description provided for @enterValue.
  ///
  /// In en, this message translates to:
  /// **'Enter value'**
  String get enterValue;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @healthRecords.
  ///
  /// In en, this message translates to:
  /// **'Health Records'**
  String get healthRecords;

  /// No description provided for @addHealthRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Health Record'**
  String get addHealthRecord;

  /// No description provided for @importedFrom.
  ///
  /// In en, this message translates to:
  /// **'Imported from'**
  String get importedFrom;

  /// No description provided for @exampleUnits.
  ///
  /// In en, this message translates to:
  /// **'Ex. steps'**
  String get exampleUnits;

  /// No description provided for @exampleValue.
  ///
  /// In en, this message translates to:
  /// **'Ex. 1200'**
  String get exampleValue;

  /// No description provided for @editRemove.
  ///
  /// In en, this message translates to:
  /// **'Edit/Remove'**
  String get editRemove;

  /// No description provided for @healthRecord.
  ///
  /// In en, this message translates to:
  /// **'Health Record'**
  String get healthRecord;

  /// No description provided for @welcomeToHealth.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Daisy Health'**
  String get welcomeToHealth;

  /// No description provided for @daisyHealthHelp.
  ///
  /// In en, this message translates to:
  /// **'Daisy Health helps you monitor activity, sleep, nutrition, and more. Connect your devices and link to services to get started.'**
  String get daisyHealthHelp;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @connectFitnessPal.
  ///
  /// In en, this message translates to:
  /// **'Connect your fitness pal'**
  String get connectFitnessPal;

  /// No description provided for @noDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No devices found. Please Turn on Bluetooth and scan'**
  String get noDevicesFound;

  /// No description provided for @linkServices.
  ///
  /// In en, this message translates to:
  /// **'Link to services'**
  String get linkServices;

  /// No description provided for @connectService.
  ///
  /// In en, this message translates to:
  /// **'Connect with service'**
  String get connectService;

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get addAccount;

  /// No description provided for @whoopFitness.
  ///
  /// In en, this message translates to:
  /// **'Whoop Fitness'**
  String get whoopFitness;

  /// No description provided for @garminHealth.
  ///
  /// In en, this message translates to:
  /// **'Garmin Health'**
  String get garminHealth;

  /// No description provided for @appleHealth.
  ///
  /// In en, this message translates to:
  /// **'Apple Health'**
  String get appleHealth;

  /// No description provided for @healthPartnerDaisy.
  ///
  /// In en, this message translates to:
  /// **'Health partner for Daisy'**
  String get healthPartnerDaisy;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @lookingForDevices.
  ///
  /// In en, this message translates to:
  /// **'Looking for devices...'**
  String get lookingForDevices;

  /// No description provided for @exploreNature.
  ///
  /// In en, this message translates to:
  /// **'Explore nature\'s beauty on our guided tours. From serene forests to breathtaking mountains, we offer experiences that rejuvenate the spirit. Join us for an adventure that combines relaxation and excitement for all!'**
  String get exploreNature;

  /// No description provided for @availableDevices.
  ///
  /// In en, this message translates to:
  /// **'Available devices will appear below.'**
  String get availableDevices;

  /// No description provided for @scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get scanAgain;

  /// No description provided for @enterPairKey.
  ///
  /// In en, this message translates to:
  /// **'Enter Pair Key'**
  String get enterPairKey;

  /// No description provided for @pairKeyDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the pair key shown on your device to connect it to Daisy Health.'**
  String get pairKeyDescription;

  /// No description provided for @resendPairKeyAfter.
  ///
  /// In en, this message translates to:
  /// **'Resend Pair key after'**
  String get resendPairKeyAfter;

  /// No description provided for @sec.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get sec;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @overallBodyPerformance.
  ///
  /// In en, this message translates to:
  /// **'Overall Body Performance'**
  String get overallBodyPerformance;

  /// No description provided for @fit.
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get fit;

  /// No description provided for @yourDataFrom.
  ///
  /// In en, this message translates to:
  /// **'Your data from'**
  String get yourDataFrom;

  /// No description provided for @heartPressure.
  ///
  /// In en, this message translates to:
  /// **'Heart pressure'**
  String get heartPressure;

  /// No description provided for @bloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get bloodPressure;

  /// No description provided for @tempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get tempo;

  /// No description provided for @metabolicVitals.
  ///
  /// In en, this message translates to:
  /// **'Metabolic Vitals'**
  String get metabolicVitals;

  /// No description provided for @energy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get energy;

  /// No description provided for @dailyActivity.
  ///
  /// In en, this message translates to:
  /// **'Daily Activity'**
  String get dailyActivity;

  /// No description provided for @totalTimeSpentToday.
  ///
  /// In en, this message translates to:
  /// **'Total time spent today'**
  String get totalTimeSpentToday;

  /// No description provided for @mins.
  ///
  /// In en, this message translates to:
  /// **'mins'**
  String get mins;

  /// No description provided for @kCal.
  ///
  /// In en, this message translates to:
  /// **'Kcal'**
  String get kCal;

  /// No description provided for @kCalBurned.
  ///
  /// In en, this message translates to:
  /// **'KCAL Burned'**
  String get kCalBurned;

  /// No description provided for @miles.
  ///
  /// In en, this message translates to:
  /// **'Miles'**
  String get miles;

  /// No description provided for @kcalBurned.
  ///
  /// In en, this message translates to:
  /// **'Kcal Burned'**
  String get kcalBurned;

  /// No description provided for @linkToService.
  ///
  /// In en, this message translates to:
  /// **'Link to service'**
  String get linkToService;

  /// No description provided for @linkToGarminDescription.
  ///
  /// In en, this message translates to:
  /// **'To connect, enter the email for the account you use with Garmin. If you don\'t know it, we can help!'**
  String get linkToGarminDescription;

  /// No description provided for @linkToWhoopDescription.
  ///
  /// In en, this message translates to:
  /// **'To connect, enter the email for the account you use with Whoop. If you don\'t know it, we can help!'**
  String get linkToWhoopDescription;

  /// No description provided for @linkToAppleDescription.
  ///
  /// In en, this message translates to:
  /// **'To connect, enter the email for the account you use with Apple. If you don\'t know it, we can help!'**
  String get linkToAppleDescription;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @accountLinkedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account has been linked successfully!'**
  String get accountLinkedSuccessfully;

  /// No description provided for @goToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Go to Dashbaord'**
  String get goToDashboard;

  /// No description provided for @allSet.
  ///
  /// In en, this message translates to:
  /// **'All set 🎉'**
  String get allSet;

  /// No description provided for @accountDontLinked.
  ///
  /// In en, this message translates to:
  /// **'Account doesn\'t linked 😔'**
  String get accountDontLinked;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again later'**
  String get tryAgain;

  /// No description provided for @connectionPending.
  ///
  /// In en, this message translates to:
  /// **'Under review. You can check the device status in the devices list.'**
  String get connectionPending;

  /// No description provided for @bluetoothDisabled.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is disabled. Please enable Bluetooth to scan for devices.'**
  String get bluetoothDisabled;

  /// No description provided for @enableBluetoothInSettings.
  ///
  /// In en, this message translates to:
  /// **'Please enable Bluetooth in your device settings to scan for devices.'**
  String get enableBluetoothInSettings;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @enableBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Enable Bluetooth'**
  String get enableBluetooth;

  /// No description provided for @accountLinked.
  ///
  /// In en, this message translates to:
  /// **'Account linked'**
  String get accountLinked;

  /// No description provided for @healthConnectRequired.
  ///
  /// In en, this message translates to:
  /// **'Health Connect required'**
  String get healthConnectRequired;

  /// No description provided for @healthConnectNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Google Fit data is provided through Health Connect. Install it from Google Play to link your activity.'**
  String get healthConnectNotInstalled;

  /// No description provided for @healthConnectUpdateRequired.
  ///
  /// In en, this message translates to:
  /// **'Health Connect update required'**
  String get healthConnectUpdateRequired;

  /// No description provided for @healthConnectOutdated.
  ///
  /// In en, this message translates to:
  /// **'Your Health Connect version is outdated. Update it from Google Play to link your activity.'**
  String get healthConnectOutdated;

  /// No description provided for @install.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get install;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @googleFit.
  ///
  /// In en, this message translates to:
  /// **'Google Fit'**
  String get googleFit;

  /// No description provided for @syncOn.
  ///
  /// In en, this message translates to:
  /// **'Sync on'**
  String get syncOn;

  /// No description provided for @syncOff.
  ///
  /// In en, this message translates to:
  /// **'Sync off'**
  String get syncOff;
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
