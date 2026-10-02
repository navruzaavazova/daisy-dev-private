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

  /// No description provided for @historyReports.
  ///
  /// In en, this message translates to:
  /// **'History & Reports'**
  String get historyReports;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @reportsWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Daisy Reports'**
  String get reportsWelcomeTitle;

  /// No description provided for @reportsWelcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Daisy Reports are vital for your well-being. They help track relaxation, reduce stress, and enhance mental clarity. By focusing on leisure, you can improve your focus and overall quality of life.'**
  String get reportsWelcomeDescription;

  /// No description provided for @unlockReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock Reports'**
  String get unlockReportsTitle;

  /// No description provided for @unlockReportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Available with Daisy Pro'**
  String get unlockReportsSubtitle;

  /// No description provided for @unlockReportsDescription.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to the premium version of Daisy to seamlessly connect with your favorite fitness devices like Apple Watch, Whoop, and Garmin. Enjoy enhanced features and better data syncing!'**
  String get unlockReportsDescription;

  /// No description provided for @subscribeCta.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribeCta;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @effiencyLevel.
  ///
  /// In en, this message translates to:
  /// **'Efficiency Level'**
  String get effiencyLevel;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @timeInCategory.
  ///
  /// In en, this message translates to:
  /// **'Time in Category'**
  String get timeInCategory;

  /// No description provided for @analysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get analysis;

  /// No description provided for @planned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get planned;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @subCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories in'**
  String get subCategories;

  /// No description provided for @work.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get work;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @relaxation.
  ///
  /// In en, this message translates to:
  /// **'Relaxation'**
  String get relaxation;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @overall.
  ///
  /// In en, this message translates to:
  /// **'Overall'**
  String get overall;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @completionPercent.
  ///
  /// In en, this message translates to:
  /// **'Completion %'**
  String get completionPercent;

  /// No description provided for @plannedVsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Planned vs Completed'**
  String get plannedVsCompleted;

  /// No description provided for @overallHealth.
  ///
  /// In en, this message translates to:
  /// **'Overall Health'**
  String get overallHealth;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @caloriesToday.
  ///
  /// In en, this message translates to:
  /// **'Calories Today -'**
  String get caloriesToday;

  /// No description provided for @kcal.
  ///
  /// In en, this message translates to:
  /// **'Kcal'**
  String get kcal;

  /// No description provided for @relaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get relaxed;

  /// No description provided for @productiveTimeOfDay.
  ///
  /// In en, this message translates to:
  /// **'Productive time'**
  String get productiveTimeOfDay;

  /// No description provided for @leisureTimeOfDay.
  ///
  /// In en, this message translates to:
  /// **'Leisure Time of day'**
  String get leisureTimeOfDay;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'saved'**
  String get saved;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// No description provided for @savedHoursAsOf.
  ///
  /// In en, this message translates to:
  /// **'as of {date}'**
  String savedHoursAsOf(String date);

  /// No description provided for @savedHoursAllTime.
  ///
  /// In en, this message translates to:
  /// **'all time'**
  String get savedHoursAllTime;

  /// No description provided for @productiveTime.
  ///
  /// In en, this message translates to:
  /// **'Productive Time'**
  String get productiveTime;

  /// No description provided for @activeHours.
  ///
  /// In en, this message translates to:
  /// **'Active Hours'**
  String get activeHours;

  /// No description provided for @dailyActivities.
  ///
  /// In en, this message translates to:
  /// **'Daily Activities'**
  String get dailyActivities;

  /// No description provided for @hobbies.
  ///
  /// In en, this message translates to:
  /// **'Hobbies'**
  String get hobbies;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @savedAmount.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedAmount;

  /// No description provided for @targetAmount.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get targetAmount;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// No description provided for @goalDue.
  ///
  /// In en, this message translates to:
  /// **'due {date}'**
  String goalDue(String date);

  /// No description provided for @relationships.
  ///
  /// In en, this message translates to:
  /// **'Relationships'**
  String get relationships;

  /// No description provided for @recentInteraction.
  ///
  /// In en, this message translates to:
  /// **'Recent Interaction'**
  String get recentInteraction;

  /// No description provided for @parents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get parents;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// No description provided for @relatives.
  ///
  /// In en, this message translates to:
  /// **'Relatives'**
  String get relatives;

  /// No description provided for @unitMin.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get unitMin;

  /// No description provided for @unitMins.
  ///
  /// In en, this message translates to:
  /// **'mins'**
  String get unitMins;

  /// No description provided for @unitHour.
  ///
  /// In en, this message translates to:
  /// **'Hr'**
  String get unitHour;

  /// No description provided for @unitHourShort.
  ///
  /// In en, this message translates to:
  /// **'hr'**
  String get unitHourShort;

  /// No description provided for @reportsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh reports'**
  String get reportsLoadFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min ago} other{{count} mins ago}}'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hr ago} other{{count} hrs ago}}'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @exportReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Report'**
  String get exportReportTitle;

  /// No description provided for @exportReportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PDF for the selected period'**
  String get exportReportSubtitle;

  /// No description provided for @downloadToDevice.
  ///
  /// In en, this message translates to:
  /// **'Download to device'**
  String get downloadToDevice;

  /// No description provided for @shareFile.
  ///
  /// In en, this message translates to:
  /// **'Share file'**
  String get shareFile;

  /// No description provided for @reportSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved'**
  String get reportSaved;

  /// No description provided for @reportPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Daisy Report'**
  String get reportPdfTitle;

  /// No description provided for @reportPdfShareSubject.
  ///
  /// In en, this message translates to:
  /// **'My Daisy report'**
  String get reportPdfShareSubject;

  /// No description provided for @reportPdfGeneratedOn.
  ///
  /// In en, this message translates to:
  /// **'Generated on {date}'**
  String reportPdfGeneratedOn(String date);

  /// No description provided for @caloriesTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories Today'**
  String get caloriesTodayLabel;

  /// No description provided for @timeSaved.
  ///
  /// In en, this message translates to:
  /// **'Time Saved'**
  String get timeSaved;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get group;

  /// No description provided for @interaction.
  ///
  /// In en, this message translates to:
  /// **'Interaction'**
  String get interaction;

  /// No description provided for @lastContact.
  ///
  /// In en, this message translates to:
  /// **'Last Contact'**
  String get lastContact;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get dueDate;

  /// No description provided for @noGroupsYet.
  ///
  /// In en, this message translates to:
  /// **'No groups yet'**
  String get noGroupsYet;

  /// No description provided for @noGoalsYet.
  ///
  /// In en, this message translates to:
  /// **'No goals yet'**
  String get noGoalsYet;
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
