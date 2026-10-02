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

  @override
  String get work => 'Work';

  @override
  String get health => 'Health';

  @override
  String get relaxation => 'Relaxation';

  @override
  String get family => 'Family';

  @override
  String get overall => 'Overall';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get completionPercent => 'Completion %';

  @override
  String get plannedVsCompleted => 'Planned vs Completed';

  @override
  String get overallHealth => 'Overall Health';

  @override
  String get steps => 'Steps';

  @override
  String get pending => 'Pending';

  @override
  String get caloriesToday => 'Calories Today -';

  @override
  String get kcal => 'Kcal';

  @override
  String get relaxed => 'Relaxed';

  @override
  String get productiveTimeOfDay => 'Productive time';

  @override
  String get leisureTimeOfDay => 'Leisure Time of day';

  @override
  String get saved => 'saved';

  @override
  String get hours => 'hours';

  @override
  String savedHoursAsOf(String date) {
    return 'as of $date';
  }

  @override
  String get savedHoursAllTime => 'all time';

  @override
  String get productiveTime => 'Productive Time';

  @override
  String get activeHours => 'Active Hours';

  @override
  String get dailyActivities => 'Daily Activities';

  @override
  String get hobbies => 'Hobbies';

  @override
  String get finance => 'Finance';

  @override
  String get savedAmount => 'Saved';

  @override
  String get targetAmount => 'Target';

  @override
  String get goals => 'Goals';

  @override
  String goalDue(String date) {
    return 'due $date';
  }

  @override
  String get relationships => 'Relationships';

  @override
  String get recentInteraction => 'Recent Interaction';

  @override
  String get parents => 'Parents';

  @override
  String get friends => 'Friends';

  @override
  String get relatives => 'Relatives';

  @override
  String get unitMin => 'min';

  @override
  String get unitMins => 'mins';

  @override
  String get unitHour => 'Hr';

  @override
  String get unitHourShort => 'hr';

  @override
  String get reportsLoadFailed => 'Couldn\'t refresh reports';

  @override
  String get retry => 'Retry';

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mins ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hrs ago',
      one: '1 hr ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get exportReportTitle => 'Export Report';

  @override
  String get exportReportSubtitle => 'PDF for the selected period';

  @override
  String get downloadToDevice => 'Download to device';

  @override
  String get shareFile => 'Share file';

  @override
  String get reportSaved => 'Report saved';

  @override
  String get reportPdfTitle => 'Daisy Report';

  @override
  String get reportPdfShareSubject => 'My Daisy report';

  @override
  String reportPdfGeneratedOn(String date) {
    return 'Generated on $date';
  }

  @override
  String get caloriesTodayLabel => 'Calories Today';

  @override
  String get timeSaved => 'Time Saved';

  @override
  String get progress => 'Progress';

  @override
  String get group => 'Group';

  @override
  String get interaction => 'Interaction';

  @override
  String get lastContact => 'Last Contact';

  @override
  String get dueDate => 'Due';

  @override
  String get noGroupsYet => 'No groups yet';

  @override
  String get noGoalsYet => 'No goals yet';
}
