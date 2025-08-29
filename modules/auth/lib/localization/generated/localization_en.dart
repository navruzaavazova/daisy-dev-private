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
  String get checkYourEmail => 'Check Your Email';

  @override
  String get weHaveSentLink =>
      'We have sent you a link to verify your email address';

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

  @override
  String get resetPasswordHere => 'Reset password here';

  @override
  String get nowChangePassword => 'Now you can change your password';

  @override
  String get wellDone => 'Well Done! Check your email  box';

  @override
  String get newPassword => 'New password';

  @override
  String get tConfirm => 'Confirm';

  @override
  String get tryGoogleAgain => 'Try Google Again';

  @override
  String get retryWithApple => 'Retry with Apple';

  @override
  String get troubleGoogle => 'Trouble signing in with Google';

  @override
  String get troubleApple => 'Trouble signing in with Apple';

  @override
  String get smthngWentWrong =>
      'Something went wrong. Please check your connection or try again in a moment.';

  @override
  String get serverError => '500';
}
