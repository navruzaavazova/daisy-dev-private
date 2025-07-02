// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get createAccount => 'Create an account';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get enterYourEmail => 'Enter your email to sign up for this app';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get dontHaveAccount => 'Don’t have account?';
}
