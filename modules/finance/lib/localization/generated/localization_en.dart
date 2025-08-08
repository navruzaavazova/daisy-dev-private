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
}
