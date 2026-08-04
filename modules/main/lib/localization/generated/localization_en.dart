// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get progress => 'Progress';

  @override
  String get work => 'Work';

  @override
  String get rest => 'Rest';

  @override
  String get family => 'Family';

  @override
  String get health => 'Health';

  @override
  String get finance => 'Finance';

  @override
  String get relax => 'Relax';

  @override
  String get setWeeklyGoal => 'Set your weekly goal';

  @override
  String get weeklyGoalReached => 'Weekly goal reached';

  @override
  String leftToYourGoal(String duration) {
    return '$duration left to your goal';
  }

  @override
  String get dynamics => 'Dynamics';

  @override
  String get start => 'Start';

  @override
  String get activities => 'Activities';

  @override
  String get meeting => 'Meeting';

  @override
  String get tasks => 'Tasks';

  @override
  String get pm => 'PM';

  @override
  String get am => 'AM';

  @override
  String get swipeFromLeftToMarkAsComplete =>
      'Swipe from left to mark as complete';

  @override
  String get askDaisyAIToCompleteQuicker => 'Ask Daisy AI to complete quicker';

  @override
  String get day => 'Day';

  @override
  String get month => 'Month';

  @override
  String get efficiencyLevel => 'Efficiency level';

  @override
  String get s => 'S';

  @override
  String get m => 'M';

  @override
  String get t => 'T';

  @override
  String get w => 'W';

  @override
  String get f => 'F';

  @override
  String get hello => 'Hello';

  @override
  String get historyAndReports => 'History and reports';

  @override
  String get operatingPrinciples => 'Operating principles';

  @override
  String get settings => 'Settings';

  @override
  String get review => 'Review';

  @override
  String get language => 'Language';

  @override
  String get subscription => 'Subscription';

  @override
  String get exports => 'Exports';

  @override
  String get logout => 'Logout';

  @override
  String get comingSoon => 'Coming soon';
}
