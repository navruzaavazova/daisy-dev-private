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
}
