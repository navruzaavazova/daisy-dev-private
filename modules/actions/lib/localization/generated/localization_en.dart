// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get workStudy => 'Work & Study';

  @override
  String get statics => 'Statistics';

  @override
  String get planned => 'Planned';

  @override
  String get completed => 'Completed';

  @override
  String get allEvent => 'All event';

  @override
  String get editRemove => 'Edit/Remove';

  @override
  String get addEvent => 'Add Event';

  @override
  String get title => 'Title';

  @override
  String get description => 'Description';

  @override
  String get startDate => 'Start date';

  @override
  String get endDate => 'End date';

  @override
  String get category => 'Category';

  @override
  String get status => 'Status';

  @override
  String get notCompleted => 'Not completed';

  @override
  String get inProgress => 'In progress';

  @override
  String get tasks => 'Tasks';

  @override
  String get meetings => 'Meetings';

  @override
  String get calls => 'Calls';

  @override
  String get projects => 'Projects';

  @override
  String get reports => 'Reports';

  @override
  String get study => 'Study';

  @override
  String get add => 'Add';

  @override
  String get cancel => 'Cancel';

  @override
  String get edit => 'Edit';

  @override
  String get allActivity => 'All activity';

  @override
  String get failed => 'Failed to load data. Please try again';

  @override
  String get eventAdded => 'Event added. You can see it on the Events page';

  @override
  String get activtiyAdded =>
      'Activity added. You can see it on the Activities page';

  @override
  String get addActivity => 'Add Activity';

  @override
  String get noActivitiesYet => 'No activities yet, add one by pressing +';

  @override
  String get oops => 'Oops! Something went wrong. Try again.';

  @override
  String get canNotBeEmpty => 'is cannot be empty';

  @override
  String get eventEdited => 'Event edited. You can see it on the Events page';

  @override
  String get activityEdited =>
      'Activity edited. You can see it on the Activities page';

  @override
  String get eventRemoved => 'Event removed.';

  @override
  String get activityRemoved => 'Activity removed.';

  @override
  String get eventDidntEdit => 'Event didn\'t edit. Please try again';

  @override
  String get activityDidntEdit => 'Activity didn\'t edit. Please try again';

  @override
  String get eventDidntRemove => 'Event didn\'t remove. Please try again';

  @override
  String get activityDidntRemove => 'Activity didn\'t remove. Please try again';

  @override
  String get loadMore => 'Load More';

  @override
  String get confirmDeletion => 'Confirm Deletion';

  @override
  String get areYouSure => 'Are you sure you want to delete this';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get enterTitle => 'Enter title';

  @override
  String get enterDescription => 'Enter description';

  @override
  String get enterStartTime => 'Enter start time';

  @override
  String get enterEndTime => 'Enter end time';

  @override
  String get date => 'Date';

  @override
  String get syncWithAppleCalendar => 'Sync with Apple Calendar';

  @override
  String get syncWithGoogleCalendar => 'Sync with Google Calendar';
}
