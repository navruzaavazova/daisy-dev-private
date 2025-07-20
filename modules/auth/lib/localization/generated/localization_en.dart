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
  String get enterYourCredential => 'Enter your credential to continue';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get dontHaveAccount => 'Don’t have account?';

  @override
  String get letsGetStarted => 'Let’s\nget started';

  @override
  String get everythingStart => 'Everything start from here';

  @override
  String get continueGoogle => 'Continue with Google';

  @override
  String get continueApple => 'Continue with Apple';

  @override
  String get logIn => 'Log in';

  @override
  String get alreadyMember => 'Already member?';

  @override
  String get emailDomain => 'email@domain.com';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get name => 'Name';

  @override
  String get signUpToGetStart => 'Sign up to get started!';

  @override
  String get isThisCorrectEmail => 'Is this the correct email?';

  @override
  String get edit => 'Edit';

  @override
  String get yes => 'Yes';

  @override
  String get verifyYourEmail => 'Verify Your Email';

  @override
  String get enterCodeInIndox => 'Enter the code we sent to your inbox';

  @override
  String get checkYourEmail => 'Check Your Email';

  @override
  String get weHaveSentLink => 'We have sent you a link to verify your email address';

  @override
  String get tReturn => 'Return';

  @override
  String get verify => 'Verify';

  @override
  String get tContinue => 'Continue';

  @override
  String get weHaveSendCode => 'We have sent a code to';

  @override
  String get letGetYouBack => 'Let’s Get You Back In';

  @override
  String get enterQuickCode => 'Enter your email — we’ll send a quick code';
}
