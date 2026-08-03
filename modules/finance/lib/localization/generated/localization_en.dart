// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get finance => 'Finance';

  @override
  String get expenses => 'Expenses';

  @override
  String get income => 'Income';

  @override
  String get balance => 'Balance';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get year => 'Year';

  @override
  String get expensesDetail => 'Expenses details';

  @override
  String get allTransaction => 'All transaction';

  @override
  String get upcomingExpenses => 'Upcoming expenses';

  @override
  String get home => 'Home';

  @override
  String get family => 'Family';

  @override
  String get food => 'Food';

  @override
  String get other => 'Other';

  @override
  String get allUpcomingExpenses => 'All upcoming expenses';

  @override
  String get repetitive => '∞ Repetitive';

  @override
  String get tNew => 'New';

  @override
  String get aed => 'AED';

  @override
  String get financialGoals => 'Financial goals';

  @override
  String get allGoals => 'All goals';

  @override
  String get left => 'Left';

  @override
  String get days => 'days..';

  @override
  String get edit => 'Edit';

  @override
  String get remove => 'Remove';

  @override
  String get getStarted => 'Get Started';

  @override
  String get financeWelcomeTitle =>
      'Achieve realistic financial goals with Daisy!';

  @override
  String get financeWelcomeSubtitle =>
      'Set realistic financial goals with Daisy! Track your activity, sleep, nutrition, and more by connecting your devices and linking to services to get started.';

  @override
  String get financialRoutineStart => 'Your financial routine Start here!';

  @override
  String overallInYear(int year) {
    return 'Overall in $year';
  }

  @override
  String get totalSavedMoney => 'Total Saved Money';

  @override
  String get finGoals => 'Fin Goals';

  @override
  String get goalsLoadError => 'Couldn\'t load your goals. Pull to retry.';

  @override
  String get noGoalsYet => 'No goals yet. Tap + to add your first one.';

  @override
  String get completed => 'Completed';

  @override
  String savedAmount(String current, String target) {
    return 'Saved: $current / $target';
  }

  @override
  String get dragToSavePrompt => 'How much did you saved? Drag me';

  @override
  String get markComplete => 'Mark Complete';

  @override
  String get editItem => 'Edit Item';

  @override
  String get targetAmount => 'Target Amount';

  @override
  String get savedAsOfNow => 'Saved as of now';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get deleteGoalTitle => 'Delete goal?';

  @override
  String get deleteGoalMessage =>
      'This will permanently remove this goal and its progress.';

  @override
  String get goalUpdateFailed => 'Couldn\'t update the goal. Please try again.';

  @override
  String get goalDeleteFailed => 'Couldn\'t delete the goal. Please try again.';
}
