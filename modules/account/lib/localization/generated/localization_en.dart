// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get subscription => 'Subscription';

  @override
  String get export => 'Export';

  @override
  String get logOut => 'Log out';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get log_out_title => 'Log out';

  @override
  String get log_out_subtitle => 'Are you sure you want to log out?';

  @override
  String get calendar => 'Manage calendar';
}
