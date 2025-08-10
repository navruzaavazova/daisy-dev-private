// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get leisure => 'Leisure & Relaxation';

  @override
  String get restTime => 'Rest time';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get rest => 'rest';

  @override
  String get active => 'Active';

  @override
  String get activeRest => 'Active rest';

  @override
  String get passiveRest => 'Passive rest';

  @override
  String get passive => 'Passive';

  @override
  String get hobbies => 'Hobbies';

  @override
  String get dailyTasks => 'Daily tasks';

  @override
  String get latestActivity => 'Latest activity';

  @override
  String get rememberBalance => 'Remember about balance';

  @override
  String get hour => 'hour';

  @override
  String get ago => 'ago..';

  @override
  String get days => 'days';

  @override
  String get day => 'day';

  @override
  String get addActivity => 'Add activity';

  @override
  String get allActivity => 'All activity';

  @override
  String get edit => 'Edit';

  @override
  String get remove => 'Remove';
}
