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

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get manageYourPreferences => 'Manage your preferences';

  @override
  String get password => 'Password';

  @override
  String get changeYourPassword => 'Change your password';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get exportYourData => 'Export your data';

  @override
  String get manageYourSubscription => 'Manage your subscription';

  @override
  String get goToSettings => 'Go to settings';

  @override
  String get healthSupport => 'Help and Support';
}
