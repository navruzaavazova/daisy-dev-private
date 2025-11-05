// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get health => 'Health & Sports';

  @override
  String get activity => 'Activity';

  @override
  String get timerPerDay => 'Time per day';

  @override
  String get todayActivity => 'Today activity';

  @override
  String get yesterdayActivity => 'Yesterday activity';

  @override
  String get bm => 'B/M';

  @override
  String get steps => 'STEPS';

  @override
  String get kcal => 'KCAL';

  @override
  String get h => 'H';

  @override
  String get m => 'M';

  @override
  String get basicRun => 'Basic run';

  @override
  String get meditation => 'Meditation';

  @override
  String get workout => 'Workout';

  @override
  String get walk => 'Walk';

  @override
  String get start => 'START';

  @override
  String get end => 'END';

  @override
  String get active => 'ACTIVE';

  @override
  String get total => 'TOTAL';

  @override
  String get km => 'KM';

  @override
  String get addWidget => 'Add widget';

  @override
  String get allHealthRecords => 'All health records';

  @override
  String get noActivities => 'No health records yet';

  @override
  String get createHealthRecord => 'Create your health record';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get enterUnits => 'Enter units';

  @override
  String get enterValue => 'Enter value';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get healthRecords => 'Health Records';

  @override
  String get addHealthRecord => 'Add Health Record';

  @override
  String get importedFrom => 'Imported from';

  @override
  String get exampleUnits => 'Ex. steps';

  @override
  String get exampleValue => 'Ex. 1200';

  @override
  String get editRemove => 'Edit/Remove';

  @override
  String get healthRecord => 'Health Record';
}
