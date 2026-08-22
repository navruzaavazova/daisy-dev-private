// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get voiceAssistant => 'Voice Assistant';

  @override
  String get tryToSay => 'Try to say your command within 1 minute';

  @override
  String get eventExample1 =>
      'Create an event for my university project ending on March 12, 2025, at 12:30 PM.';

  @override
  String get eventExample2 =>
      'I want to create an event called \\\'University Project\\\' with the deadline set to March 12, 2025, at 12:30 PM.';

  @override
  String get activityExample1 =>
      'Add an activity called \'Prepare slides\' to my \'University Project\' event.';

  @override
  String get example => 'Example';

  @override
  String get askSomething => 'Ask something...';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get requestSuccess => 'Your request created successfully';

  @override
  String get failedCreate => 'Failed to create your request';

  @override
  String get whatsTheTaskYouWantDaisyAddTask =>
      'What would you like Daisy to help with?';

  @override
  String get typeHere => 'Type here…';

  @override
  String get daisyAI => 'Daisy AI';

  @override
  String get aiLimitTitle => 'You\'ve used up your free AI';

  @override
  String get aiLimitSubtitle => 'Daisy needs a Pro plan to keep going';

  @override
  String get aiLimitDescription =>
      'Your free AI requests for this period are done. Go Pro for unlimited voice and text requests — or come back when your limit resets.';

  @override
  String get aiLimitUpgradeCta => 'Go Pro';

  @override
  String get aiLimitDismiss => 'Not now';
}
