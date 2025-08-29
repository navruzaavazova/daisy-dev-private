// ignore_for_file: always_use_package_imports
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'localization_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @enterYourCredential.
  ///
  /// In en, this message translates to:
  /// **'Enter your credential to continue'**
  String get enterYourCredential;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don’t have account?'**
  String get dontHaveAccount;

  /// No description provided for @letsGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Let’s\nget started'**
  String get letsGetStarted;

  /// No description provided for @everythingStart.
  ///
  /// In en, this message translates to:
  /// **'Everything start from here'**
  String get everythingStart;

  /// No description provided for @continueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueGoogle;

  /// No description provided for @continueApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueApple;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @alreadyMember.
  ///
  /// In en, this message translates to:
  /// **'Already member?'**
  String get alreadyMember;

  /// No description provided for @emailDomain.
  ///
  /// In en, this message translates to:
  /// **'email@domain.com'**
  String get emailDomain;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @signUpToGetStart.
  ///
  /// In en, this message translates to:
  /// **'Sign up to get started!'**
  String get signUpToGetStart;

  /// No description provided for @checkYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Check Your Email'**
  String get checkYourEmail;

  /// No description provided for @weHaveSentLink.
  ///
  /// In en, this message translates to:
  /// **'We have sent you a link to verify your email address'**
  String get weHaveSentLink;

  /// No description provided for @tReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get tReturn;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @tContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tContinue;

  /// No description provided for @weHaveSendCode.
  ///
  /// In en, this message translates to:
  /// **'We have sent a code to'**
  String get weHaveSendCode;

  /// No description provided for @letGetYouBack.
  ///
  /// In en, this message translates to:
  /// **'Let’s Get You Back In'**
  String get letGetYouBack;

  /// No description provided for @enterQuickCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your email — we’ll send a quick code'**
  String get enterQuickCode;

  /// No description provided for @resetPasswordHere.
  ///
  /// In en, this message translates to:
  /// **'Reset password here'**
  String get resetPasswordHere;

  /// No description provided for @nowChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Now you can change your password'**
  String get nowChangePassword;

  /// No description provided for @wellDone.
  ///
  /// In en, this message translates to:
  /// **'Well Done! Check your email  box'**
  String get wellDone;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @tConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get tConfirm;

  /// No description provided for @tryGoogleAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Google Again'**
  String get tryGoogleAgain;

  /// No description provided for @retryWithApple.
  ///
  /// In en, this message translates to:
  /// **'Retry with Apple'**
  String get retryWithApple;

  /// No description provided for @troubleGoogle.
  ///
  /// In en, this message translates to:
  /// **'Trouble signing in with Google'**
  String get troubleGoogle;

  /// No description provided for @troubleApple.
  ///
  /// In en, this message translates to:
  /// **'Trouble signing in with Apple'**
  String get troubleApple;

  /// No description provided for @smthngWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please check your connection or try again in a moment.'**
  String get smthngWentWrong;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'500'**
  String get serverError;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return L10nEn();
  }

  throw FlutterError(
      'L10n.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
