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
  String get reportsTitle => 'Reports';

  @override
  String get reportsWelcomeTitle => 'Welcome to Daisy Reports';

  @override
  String get reportsWelcomeDescription =>
      'Daisy Reports are vital for your well-being. They help track relaxation, reduce stress, and enhance mental clarity. By focusing on leisure, you can improve your focus and overall quality of life.';

  @override
  String get unlockReportsTitle => 'Unlock Reports';

  @override
  String get unlockReportsSubtitle => 'Available with Daisy Pro';

  @override
  String get unlockReportsDescription =>
      'Upgrade to the premium version of Daisy to seamlessly connect with your favorite fitness devices like Apple Watch, Whoop, and Garmin. Enjoy enhanced features and better data syncing!';

  @override
  String get subscribeCta => 'Subscribe';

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
