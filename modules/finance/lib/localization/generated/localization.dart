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

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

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

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @expensesDetail.
  ///
  /// In en, this message translates to:
  /// **'Expenses details'**
  String get expensesDetail;

  /// No description provided for @allTransaction.
  ///
  /// In en, this message translates to:
  /// **'All transaction'**
  String get allTransaction;

  /// No description provided for @upcomingExpenses.
  ///
  /// In en, this message translates to:
  /// **'Upcoming expenses'**
  String get upcomingExpenses;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @food.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get food;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @allUpcomingExpenses.
  ///
  /// In en, this message translates to:
  /// **'All upcoming expenses'**
  String get allUpcomingExpenses;

  /// No description provided for @repetitive.
  ///
  /// In en, this message translates to:
  /// **'∞ Repetitive'**
  String get repetitive;

  /// No description provided for @tNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get tNew;

  /// No description provided for @aed.
  ///
  /// In en, this message translates to:
  /// **'AED'**
  String get aed;

  /// No description provided for @financialGoals.
  ///
  /// In en, this message translates to:
  /// **'Financial goals'**
  String get financialGoals;

  /// No description provided for @allGoals.
  ///
  /// In en, this message translates to:
  /// **'All goals'**
  String get allGoals;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get left;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days..'**
  String get days;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @financeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Achieve realistic financial goals with Daisy!'**
  String get financeWelcomeTitle;

  /// No description provided for @financeWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set realistic financial goals with Daisy! Track your activity, sleep, nutrition, and more by connecting your devices and linking to services to get started.'**
  String get financeWelcomeSubtitle;

  /// No description provided for @financialRoutineStart.
  ///
  /// In en, this message translates to:
  /// **'Your financial routine Start here!'**
  String get financialRoutineStart;

  /// No description provided for @overallInYear.
  ///
  /// In en, this message translates to:
  /// **'Overall in {year}'**
  String overallInYear(int year);

  /// No description provided for @totalSavedMoney.
  ///
  /// In en, this message translates to:
  /// **'Total Saved Money'**
  String get totalSavedMoney;

  /// No description provided for @finGoals.
  ///
  /// In en, this message translates to:
  /// **'Fin Goals'**
  String get finGoals;

  /// No description provided for @goalsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your goals. Pull to retry.'**
  String get goalsLoadError;

  /// No description provided for @noGoalsYet.
  ///
  /// In en, this message translates to:
  /// **'No goals yet. Tap + to add your first one.'**
  String get noGoalsYet;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @savedAmount.
  ///
  /// In en, this message translates to:
  /// **'Saved: {current} / {target}'**
  String savedAmount(String current, String target);

  /// No description provided for @dragToSavePrompt.
  ///
  /// In en, this message translates to:
  /// **'How much did you saved? Drag me'**
  String get dragToSavePrompt;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark Complete'**
  String get markComplete;

  /// No description provided for @editItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get editItem;

  /// No description provided for @targetAmount.
  ///
  /// In en, this message translates to:
  /// **'Target Amount'**
  String get targetAmount;

  /// No description provided for @savedAsOfNow.
  ///
  /// In en, this message translates to:
  /// **'Saved as of now'**
  String get savedAsOfNow;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete goal?'**
  String get deleteGoalTitle;

  /// No description provided for @deleteGoalMessage.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove this goal and its progress.'**
  String get deleteGoalMessage;

  /// No description provided for @goalUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the goal. Please try again.'**
  String get goalUpdateFailed;

  /// No description provided for @goalDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the goal. Please try again.'**
  String get goalDeleteFailed;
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
