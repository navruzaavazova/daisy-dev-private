// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get serverErrorTitle => 'Server Error';

  @override
  String get serverErrorSubtitle =>
      'Some trouble with server. Please try again later';

  @override
  String get notCompleted => 'Not completed';

  @override
  String get inProgress => 'In progress';

  @override
  String get completed => 'Completed';

  @override
  String get meetings => 'Meetings';

  @override
  String get swipeFromLeftToMarkAsComplete =>
      'Swipe from left to mark as complete';

  @override
  String get tasks => 'Tasks';

  @override
  String get family => 'Family';

  @override
  String get okay => 'Ok';

  @override
  String get yes => 'Yes';

  @override
  String get noo => 'No';

  @override
  String get pm => 'PM';

  @override
  String get am => 'AM';

  @override
  String get sun => 'SUN';

  @override
  String get mon => 'MON';

  @override
  String get tue => 'TUE';

  @override
  String get wed => 'WED';

  @override
  String get thu => 'THU';

  @override
  String get fri => 'FRI';

  @override
  String get sat => 'SAT';

  @override
  String get errorGenericTitle => 'Something went wrong';

  @override
  String get errorOfflineTitle => 'You\'re offline';

  @override
  String get errorSessionTitle => 'Session expired';

  @override
  String get errorGenericMessage => 'Something went wrong. Please try again.';

  @override
  String get errorOfflineMessage =>
      'Check your internet connection and try again.';

  @override
  String get errorServerMessage =>
      'Our servers are having a moment. Please try again shortly.';

  @override
  String get errorSessionMessage => 'Please sign in again to continue.';

  @override
  String get errorTimeoutMessage =>
      'This is taking longer than usual. Please try again.';

  @override
  String get errorNotFoundMessage => 'This is no longer available.';

  @override
  String get errorForbiddenMessage => 'You don\'t have access to this.';

  @override
  String get errorParseMessage =>
      'We couldn\'t read the response. Please try again.';

  @override
  String get errorRateLimitTitle => 'Limit reached';

  @override
  String get errorRateLimitMessage =>
      'You\'ve hit the limit for now. Please try again later.';

  @override
  String get actionTryAgain => 'Try again';

  @override
  String get actionStartOver => 'Start over';
}
