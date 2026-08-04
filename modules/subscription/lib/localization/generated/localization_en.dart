// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get ok => 'Ok';

  @override
  String get gptRequests => 'GPT requests';

  @override
  String get aiReportsRecommendations => 'AI reports and recommendations';

  @override
  String get dataExport => 'Data export';

  @override
  String get extendedActivityHistory => 'Extended activity history';

  @override
  String get flexibleGoalSetting => 'Flexible goal setting';

  @override
  String get multipleApiIntegration => 'Integration with multiple API sources';

  @override
  String get subscriptionActivated =>
      'Subscription activated. Thank you for supporting the project!';

  @override
  String get upgradePlan => 'Upgrade plan';

  @override
  String get upgradeToPro => 'Upgrade to Pro';

  @override
  String get free => 'Free';

  @override
  String get pro => 'Pro';

  @override
  String get subscription => 'Subscription';

  @override
  String get yourCurrentPlan => 'Your current plan';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get subscriptionHasNotBeenActivated =>
      'The subscription has not been activated. Please try again later!';

  @override
  String get upgradeToExtend => 'Upgrade to Pro to extend your opportunities';

  @override
  String get subscribeFor => 'Subscribe for';

  @override
  String get veryCool => 'Very Cool';

  @override
  String get planExpirationDate => 'Expiration date of the plan';

  @override
  String get cancelSubscription => 'Cancel my subscription';

  @override
  String get subscriptionDetail => 'Subscription detail';

  @override
  String get subscriptionOpportunity => 'Subscription opportunity';

  @override
  String get requestAI => 'request for AI in a day';

  @override
  String get unlimitedAIRequest => 'Unlimite AI requests';

  @override
  String get agreement =>
      'Your current data plan is free. By subscribing to the Pro Plan, you agree to Daisy\'s Terms of Service and Privacy Policy.';

  @override
  String get renewMySubscription => 'Renew my subscription';

  @override
  String get renewYourSubscription => 'Renew your subscription';

  @override
  String get keepEnjoying => 'Keep enjoying all opportunities';

  @override
  String get renew => 'Renew';

  @override
  String get areYouSureCancel =>
      'Are you sure you want to cancel your subscription?';

  @override
  String get noRefunds =>
      'No refunds will be issued if you cancel your subscription ';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get subscriptionCanceled => 'Subscription canceled!';

  @override
  String get tReturn => 'Return';

  @override
  String get enterCardDetails => 'Enter your card details';

  @override
  String get youWillBilledAutomatially =>
      'You’ll be billed automatically every month until you cancel.';

  @override
  String get byTappingSubscribe =>
      'By tapping “Subscribe”, you agree to automatic monthly payments. If the price changes, we’ll notify you in advance. You can cancel anytime in your account settings. See our Terms of Use and Privacy Policy for more details';

  @override
  String get somethingWentWrong =>
      'Something went wrong. Please check your connection or try again';

  @override
  String get sayHelloDaisyPro => 'Say hello to Daisy Pro';

  @override
  String get notificationAllow =>
      'Allow notifications about new coming styles and special offer from Artify.';

  @override
  String get notNow => 'Not Now';

  @override
  String get explorePlans => 'Explore Plans';

  @override
  String get plans => 'Plans';

  @override
  String get fitnessReports => 'Fitness Reports';

  @override
  String get download => 'Download';

  @override
  String get membership => 'Membership';

  @override
  String get getDaisyPro => 'Get Daisy Pro';

  @override
  String get unlimitedAIAccess => 'Unlimited AI Access';

  @override
  String get detailedSolution => 'Detailed Step-by-Step Solutions';

  @override
  String get moreFeatures => 'More Features';

  @override
  String get personalizedLearningPlans => 'Personalized Learning Plans';

  @override
  String get customerSupport => '24/7 Customer Support';

  @override
  String get monthly => 'Monthly';

  @override
  String get month => 'month';

  @override
  String get trial => '7-day free trial';

  @override
  String get yearly => 'Yearly';

  @override
  String get year => 'year';

  @override
  String get save => 'Save';

  @override
  String get status => 'Status';

  @override
  String get active => 'Active!';

  @override
  String get home => 'Home';

  @override
  String get planSlideTasksTitle => 'Tasks & To-Do';

  @override
  String get planSlideTasksSubtitle =>
      'Keep your errands and tasks under control together with Daisy AI.';

  @override
  String get planSlideFitnessSubtitle =>
      'Track your workouts and see how your activity changes week by week.';

  @override
  String get planSlideCalendarTitle => 'Smart Planning';

  @override
  String get planSlideCalendarSubtitle =>
      'Plan your day, sync your calendars and never miss an event again.';

  @override
  String get planSlideFinanceTitle => 'Money & Payments';

  @override
  String get planSlideFinanceSubtitle =>
      'Keep an eye on your spending, payments and subscriptions in one place.';

  @override
  String expiringOn(String date) {
    return 'Expiring on $date';
  }

  @override
  String renewingOn(String date) {
    return 'Renewing on $date';
  }

  @override
  String get failed => 'Failed!';

  @override
  String get paymentFailedDescription =>
      'Something went wrong and the payment didn’t go through. You haven’t been charged — you can try again.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get trialBadge => 'Trial';

  @override
  String trialBadgeDays(int days) {
    return 'Trial · ${days}d';
  }
}
