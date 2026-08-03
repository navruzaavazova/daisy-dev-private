// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get historyReports => 'History & Reports';

  @override
  String get reportFreeTitle => 'This is a free account';

  @override
  String get reportFreeDescription =>
      'Reports and data export are available with Daisy Pro.';

  @override
  String get reportTrialEndedTitle => 'Your free trial has ended';

  @override
  String get reportTrialEndedDescription =>
      'Subscribe to Daisy Pro to get your reports back.';

  @override
  String get reportUpgradeCta => 'Upgrade to Pro';

  @override
  String get reportProTitle => 'This is a paid account';

  @override
  String get reportProDescription => 'Reports are coming soon.';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get effiencyLevel => 'Efficiency Level';

  @override
  String get statistics => 'Statistics';

  @override
  String get noDataAvailable => 'No data available';

  @override
  String get loading => 'Loading...';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get refresh => 'Refresh';

  @override
  String get timeInCategory => 'Time in Category';

  @override
  String get analysis => 'Analysis';

  @override
  String get planned => 'Planned';

  @override
  String get completed => 'Completed';

  @override
  String get history => 'History';

  @override
  String get subCategories => 'Categories in';
}
