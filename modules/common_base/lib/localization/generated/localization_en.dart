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
}
