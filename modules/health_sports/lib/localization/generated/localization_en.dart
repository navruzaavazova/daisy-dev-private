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
}
