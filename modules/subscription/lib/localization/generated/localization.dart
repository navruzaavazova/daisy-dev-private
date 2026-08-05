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

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @gptRequests.
  ///
  /// In en, this message translates to:
  /// **'GPT requests'**
  String get gptRequests;

  /// No description provided for @aiReportsRecommendations.
  ///
  /// In en, this message translates to:
  /// **'AI reports and recommendations'**
  String get aiReportsRecommendations;

  /// No description provided for @dataExport.
  ///
  /// In en, this message translates to:
  /// **'Data export'**
  String get dataExport;

  /// No description provided for @extendedActivityHistory.
  ///
  /// In en, this message translates to:
  /// **'Extended activity history'**
  String get extendedActivityHistory;

  /// No description provided for @flexibleGoalSetting.
  ///
  /// In en, this message translates to:
  /// **'Flexible goal setting'**
  String get flexibleGoalSetting;

  /// No description provided for @multipleApiIntegration.
  ///
  /// In en, this message translates to:
  /// **'Integration with multiple API sources'**
  String get multipleApiIntegration;

  /// No description provided for @subscriptionActivated.
  ///
  /// In en, this message translates to:
  /// **'Subscription activated. Thank you for supporting the project!'**
  String get subscriptionActivated;

  /// No description provided for @upgradePlan.
  ///
  /// In en, this message translates to:
  /// **'Upgrade plan'**
  String get upgradePlan;

  /// No description provided for @upgradeToPro.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get upgradeToPro;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @pro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get pro;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @yourCurrentPlan.
  ///
  /// In en, this message translates to:
  /// **'Your current plan'**
  String get yourCurrentPlan;

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribe;

  /// No description provided for @subscriptionHasNotBeenActivated.
  ///
  /// In en, this message translates to:
  /// **'The subscription has not been activated. Please try again later!'**
  String get subscriptionHasNotBeenActivated;

  /// No description provided for @upgradeToExtend.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro to extend your opportunities'**
  String get upgradeToExtend;

  /// No description provided for @subscribeFor.
  ///
  /// In en, this message translates to:
  /// **'Subscribe for'**
  String get subscribeFor;

  /// No description provided for @veryCool.
  ///
  /// In en, this message translates to:
  /// **'Very Cool'**
  String get veryCool;

  /// No description provided for @planExpirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration date of the plan'**
  String get planExpirationDate;

  /// No description provided for @cancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel my subscription'**
  String get cancelSubscription;

  /// No description provided for @subscriptionDetail.
  ///
  /// In en, this message translates to:
  /// **'Subscription detail'**
  String get subscriptionDetail;

  /// No description provided for @subscriptionOpportunity.
  ///
  /// In en, this message translates to:
  /// **'Subscription opportunity'**
  String get subscriptionOpportunity;

  /// No description provided for @requestAI.
  ///
  /// In en, this message translates to:
  /// **'request for AI in a day'**
  String get requestAI;

  /// No description provided for @unlimitedAIRequest.
  ///
  /// In en, this message translates to:
  /// **'Unlimite AI requests'**
  String get unlimitedAIRequest;

  /// No description provided for @agreement.
  ///
  /// In en, this message translates to:
  /// **'Your current data plan is free. By subscribing to the Pro Plan, you agree to Daisy\'s Terms of Service and Privacy Policy.'**
  String get agreement;

  /// No description provided for @renewMySubscription.
  ///
  /// In en, this message translates to:
  /// **'Renew my subscription'**
  String get renewMySubscription;

  /// No description provided for @renewYourSubscription.
  ///
  /// In en, this message translates to:
  /// **'Renew your subscription'**
  String get renewYourSubscription;

  /// No description provided for @keepEnjoying.
  ///
  /// In en, this message translates to:
  /// **'Keep enjoying all opportunities'**
  String get keepEnjoying;

  /// No description provided for @renew.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get renew;

  /// No description provided for @areYouSureCancel.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel your subscription?'**
  String get areYouSureCancel;

  /// No description provided for @noRefunds.
  ///
  /// In en, this message translates to:
  /// **'No refunds will be issued if you cancel your subscription '**
  String get noRefunds;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @subscriptionCanceled.
  ///
  /// In en, this message translates to:
  /// **'Subscription canceled!'**
  String get subscriptionCanceled;

  /// No description provided for @tReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get tReturn;

  /// No description provided for @enterCardDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter your card details'**
  String get enterCardDetails;

  /// No description provided for @youWillBilledAutomatially.
  ///
  /// In en, this message translates to:
  /// **'You’ll be billed automatically every month until you cancel.'**
  String get youWillBilledAutomatially;

  /// No description provided for @byTappingSubscribe.
  ///
  /// In en, this message translates to:
  /// **'By tapping “Subscribe”, you agree to automatic monthly payments. If the price changes, we’ll notify you in advance. You can cancel anytime in your account settings. See our Terms of Use and Privacy Policy for more details'**
  String get byTappingSubscribe;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please check your connection or try again'**
  String get somethingWentWrong;

  /// No description provided for @sayHelloDaisyPro.
  ///
  /// In en, this message translates to:
  /// **'Say hello to Daisy Pro'**
  String get sayHelloDaisyPro;

  /// No description provided for @notificationAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications about new coming styles and special offer from Artify.'**
  String get notificationAllow;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @explorePlans.
  ///
  /// In en, this message translates to:
  /// **'Explore Plans'**
  String get explorePlans;

  /// No description provided for @plans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get plans;

  /// No description provided for @fitnessReports.
  ///
  /// In en, this message translates to:
  /// **'Fitness Reports'**
  String get fitnessReports;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @membership.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get membership;

  /// No description provided for @getDaisyPro.
  ///
  /// In en, this message translates to:
  /// **'Get Daisy Pro'**
  String get getDaisyPro;

  /// No description provided for @unlimitedAIAccess.
  ///
  /// In en, this message translates to:
  /// **'Unlimited AI Access'**
  String get unlimitedAIAccess;

  /// No description provided for @detailedSolution.
  ///
  /// In en, this message translates to:
  /// **'Detailed Step-by-Step Solutions'**
  String get detailedSolution;

  /// No description provided for @moreFeatures.
  ///
  /// In en, this message translates to:
  /// **'More Features'**
  String get moreFeatures;

  /// No description provided for @personalizedLearningPlans.
  ///
  /// In en, this message translates to:
  /// **'Personalized Learning Plans'**
  String get personalizedLearningPlans;

  /// No description provided for @customerSupport.
  ///
  /// In en, this message translates to:
  /// **'24/7 Customer Support'**
  String get customerSupport;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @trial.
  ///
  /// In en, this message translates to:
  /// **'7-day free trial'**
  String get trial;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active!'**
  String get active;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @planSlideTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks & To-Do'**
  String get planSlideTasksTitle;

  /// No description provided for @planSlideTasksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your errands and tasks under control together with Daisy AI.'**
  String get planSlideTasksSubtitle;

  /// No description provided for @planSlideFitnessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your workouts and see how your activity changes week by week.'**
  String get planSlideFitnessSubtitle;

  /// No description provided for @planSlideCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Planning'**
  String get planSlideCalendarTitle;

  /// No description provided for @planSlideCalendarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your day, sync your calendars and never miss an event again.'**
  String get planSlideCalendarSubtitle;

  /// No description provided for @planSlideFinanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Money & Payments'**
  String get planSlideFinanceTitle;

  /// No description provided for @planSlideFinanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep an eye on your spending, payments and subscriptions in one place.'**
  String get planSlideFinanceSubtitle;

  /// Subscription expiry line on the payment result screen
  ///
  /// In en, this message translates to:
  /// **'Expiring on {date}'**
  String expiringOn(String date);

  /// Next billing date on the payment result screen
  ///
  /// In en, this message translates to:
  /// **'Renewing on {date}'**
  String renewingOn(String date);

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed!'**
  String get failed;

  /// No description provided for @paymentFailedDescription.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong and the payment didn’t go through. You haven’t been charged — you can try again.'**
  String get paymentFailedDescription;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @trialBadge.
  ///
  /// In en, this message translates to:
  /// **'Trial'**
  String get trialBadge;

  /// Pro badge during the free trial, with days left
  ///
  /// In en, this message translates to:
  /// **'Trial · {days}d'**
  String trialBadgeDays(int days);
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
