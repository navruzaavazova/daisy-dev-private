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

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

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

  /// No description provided for @signUpGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Google'**
  String get signUpGoogle;

  /// No description provided for @signUpApple.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Apple'**
  String get signUpApple;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @contueWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with Email'**
  String get contueWithEmail;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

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

  /// No description provided for @welcomeToDaisy.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcomeToDaisy;

  /// No description provided for @daisy.
  ///
  /// In en, this message translates to:
  /// **'Daisy'**
  String get daisy;

  /// No description provided for @friendlyFace.
  ///
  /// In en, this message translates to:
  /// **'A friendly face for every day.'**
  String get friendlyFace;

  /// No description provided for @alwaysKind.
  ///
  /// In en, this message translates to:
  /// **'Always kind and sincere.'**
  String get alwaysKind;

  /// No description provided for @tContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tContinue;

  /// No description provided for @thePhilosophyOfLife.
  ///
  /// In en, this message translates to:
  /// **'The philosophy of life!'**
  String get thePhilosophyOfLife;

  /// No description provided for @videoPlaysInBackgroundExplainingDaisy.
  ///
  /// In en, this message translates to:
  /// **'Video plays in background explaining how Daisy represents life'**
  String get videoPlaysInBackgroundExplainingDaisy;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'FAMILY'**
  String get family;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @howDaisyWorks.
  ///
  /// In en, this message translates to:
  /// **'How Daisy works'**
  String get howDaisyWorks;

  /// No description provided for @youSpeak.
  ///
  /// In en, this message translates to:
  /// **'You Speak'**
  String get youSpeak;

  /// No description provided for @tellDaisy.
  ///
  /// In en, this message translates to:
  /// **'Tell Daisy what you did today'**
  String get tellDaisy;

  /// No description provided for @daisyObserves.
  ///
  /// In en, this message translates to:
  /// **'Daisy Observes'**
  String get daisyObserves;

  /// No description provided for @weGatherData.
  ///
  /// In en, this message translates to:
  /// **'We gather data from your apps'**
  String get weGatherData;

  /// No description provided for @youUnderstand.
  ///
  /// In en, this message translates to:
  /// **'You understand'**
  String get youUnderstand;

  /// No description provided for @seePatterns.
  ///
  /// In en, this message translates to:
  /// **'See patterns, connections, balance'**
  String get seePatterns;

  /// No description provided for @noJudgment.
  ///
  /// In en, this message translates to:
  /// **'No judgement. just gentle awareness.'**
  String get noJudgment;

  /// No description provided for @voiceEasiest.
  ///
  /// In en, this message translates to:
  /// **'Voice is the easiest way!'**
  String get voiceEasiest;

  /// No description provided for @toCapture.
  ///
  /// In en, this message translates to:
  /// **'to capture your day'**
  String get toCapture;

  /// No description provided for @walked.
  ///
  /// In en, this message translates to:
  /// **'I walked for 30 minutes this morning'**
  String get walked;

  /// No description provided for @spendHours.
  ///
  /// In en, this message translates to:
  /// **'Spent 2 hours with my kids'**
  String get spendHours;

  /// No description provided for @daisyUseAI.
  ///
  /// In en, this message translates to:
  /// **'Daisy may use AI to process your speech data'**
  String get daisyUseAI;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @termsOfUsageAndPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Terms of usage and privacy policy'**
  String get termsOfUsageAndPrivacyPolicy;

  /// No description provided for @terms_full_text.
  ///
  /// In en, this message translates to:
  /// **'Introduction\n\nThese Website Standard Terms and Conditions written on this webpage shall manage your use of our website, Website Name accessible at Website.com.\n\nThese Terms will be applied fully and affect your use of this Website. By using this Website, you agree to accept all terms and conditions written here. You must not use this Website if you disagree with any of these Website Standard Terms and Conditions.\n\nMinors or people below 18 years old are not allowed to use this Website.\n\nIntellectual Property Rights\n\nOther than the content you own, under these Terms, Company Name and/or its licensors own all the intellectual property rights and materials contained in this Website.\n\nYou are granted a limited license only for purposes of viewing the material contained on this Website.\n\nRestrictions\n\nYou are specifically restricted from all of the following:\n- Publishing any Website material in any other media\n- Selling, sublicensing and/or otherwise commercializing any Website material\n- Publicly performing and/or showing any Website material\n- Using this Website in any way that is or may be damaging to this Website\n- Using this Website in any way that impacts user access to this Website\n- Using this Website contrary to applicable laws and regulations, or in any way that may cause harm to the Website, or to any person or business entity\n- Engaging in any data mining, data harvesting, data extracting or any other similar activity in relation to this Website\n- Using this Website to engage in any advertising or marketing\n\nCertain areas of this Website are restricted from access by you and Company Name may further restrict access to any areas of this Website at any time, at its absolute discretion.\n\nAny user ID and password you may have for this Website are confidential and you must maintain confidentiality.\n\nYour Content\n\nIn these Website Standard Terms and Conditions, \"Your Content\" shall mean any audio, video, text, images or other material you choose to display on this Website.\n\nBy displaying Your Content, you grant Company Name a non-exclusive, worldwide, irrevocable, sublicensable license to use, reproduce, adapt, publish, translate and distribute it in any and all media.\n\nYour Content must be your own and must not infringe upon any third-party rights.\n\nCompany Name reserves the right to remove any of Your Content from this Website at any time without notice.\n\nNo warranties\n\nThis Website is provided \"as is,\" without warranties of any kind.'**
  String get terms_full_text;

  /// No description provided for @receiveWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'To receive a welcome message, enter your email '**
  String get receiveWelcomeMessage;

  /// No description provided for @agreeDaisyServices.
  ///
  /// In en, this message translates to:
  /// **'Agree to Daisy Services'**
  String get agreeDaisyServices;

  /// No description provided for @agreeProceed.
  ///
  /// In en, this message translates to:
  /// **'Agree & Proceed'**
  String get agreeProceed;

  /// No description provided for @agreeAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Agree and Continue'**
  String get agreeAndContinue;

  /// No description provided for @loginOrSignup.
  ///
  /// In en, this message translates to:
  /// **'Login or Sign-up to Daisy'**
  String get loginOrSignup;

  /// No description provided for @existingUserLogin.
  ///
  /// In en, this message translates to:
  /// **'Existing User? Login'**
  String get existingUserLogin;

  /// No description provided for @newUserSignup.
  ///
  /// In en, this message translates to:
  /// **'New to Daisy? Signup'**
  String get newUserSignup;

  /// No description provided for @loginToDaisy.
  ///
  /// In en, this message translates to:
  /// **'Login to Daisy'**
  String get loginToDaisy;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Login with Google'**
  String get loginWithGoogle;

  /// No description provided for @loginWithApple.
  ///
  /// In en, this message translates to:
  /// **'Login with Apple'**
  String get loginWithApple;

  /// Greeting returning user with name
  ///
  /// In en, this message translates to:
  /// **'Welcome Back, {name}!'**
  String welcomeBackName(String name);

  /// No description provided for @gladToSeeYouAgain.
  ///
  /// In en, this message translates to:
  /// **'Glad to see you again!'**
  String get gladToSeeYouAgain;

  /// No description provided for @continueToDaisy.
  ///
  /// In en, this message translates to:
  /// **'Continue to Daisy'**
  String get continueToDaisy;

  /// No description provided for @hiImDaisy.
  ///
  /// In en, this message translates to:
  /// **'Hi there, I\'m Daisy.'**
  String get hiImDaisy;

  /// No description provided for @helpNoticePatterns.
  ///
  /// In en, this message translates to:
  /// **'I\'m here to help you notice patterns in your life'**
  String get helpNoticePatterns;

  /// No description provided for @shallWeBegin.
  ///
  /// In en, this message translates to:
  /// **'Shall we begin?'**
  String get shallWeBegin;

  /// No description provided for @signupWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign-up with Email'**
  String get signupWithEmail;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your Email Address'**
  String get enterEmail;

  /// No description provided for @writeHereOptional.
  ///
  /// In en, this message translates to:
  /// **'Write here (Optional)'**
  String get writeHereOptional;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @hey.
  ///
  /// In en, this message translates to:
  /// **'Hey,'**
  String get hey;

  /// No description provided for @signInOurApplication.
  ///
  /// In en, this message translates to:
  /// **'Sign in to our application now'**
  String get signInOurApplication;

  /// No description provided for @whatYourName.
  ///
  /// In en, this message translates to:
  /// **'What’s your name?'**
  String get whatYourName;

  /// No description provided for @youCanSpeakYourAge.
  ///
  /// In en, this message translates to:
  /// **'You can speak your age. While we capture it via voice!'**
  String get youCanSpeakYourAge;

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get listening;

  /// No description provided for @youCanTypeYourAge.
  ///
  /// In en, this message translates to:
  /// **'You can type your age.'**
  String get youCanTypeYourAge;

  /// No description provided for @voiceRecognizing.
  ///
  /// In en, this message translates to:
  /// **'Recognizing...'**
  String get voiceRecognizing;

  /// No description provided for @voiceErrorMicPermission.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is needed to capture your age by voice.'**
  String get voiceErrorMicPermission;

  /// No description provided for @voiceErrorNotRecognized.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t catch your age, please try again.'**
  String get voiceErrorNotRecognized;

  /// No description provided for @voiceErrorTranscription.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, please try again.'**
  String get voiceErrorTranscription;

  /// No description provided for @voice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get voice;

  /// No description provided for @youCanType.
  ///
  /// In en, this message translates to:
  /// **'You can type if you want.'**
  String get youCanType;

  /// No description provided for @interact.
  ///
  /// In en, this message translates to:
  /// **'Interact'**
  String get interact;

  /// No description provided for @mayIAskYou.
  ///
  /// In en, this message translates to:
  /// **'May i ask you,whats your'**
  String get mayIAskYou;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterFullName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterName;

  /// No description provided for @notNameAskName.
  ///
  /// In en, this message translates to:
  /// **'I know that you are not Jhon Doe'**
  String get notNameAskName;

  /// No description provided for @letMeKnowYourName.
  ///
  /// In en, this message translates to:
  /// **'let me know your name,'**
  String get letMeKnowYourName;

  /// No description provided for @orAreYou.
  ///
  /// In en, this message translates to:
  /// **'or are you'**
  String get orAreYou;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender?'**
  String get gender;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @daysOnEarth.
  ///
  /// In en, this message translates to:
  /// **'I am 310 days in this earth, and you?'**
  String get daysOnEarth;

  /// No description provided for @allowAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow Access'**
  String get allowAccess;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @selectYourGender.
  ///
  /// In en, this message translates to:
  /// **'Select your Gender'**
  String get selectYourGender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @setPassword.
  ///
  /// In en, this message translates to:
  /// **'Set Password'**
  String get setPassword;

  /// No description provided for @letsCreateSuperSecretPassword.
  ///
  /// In en, this message translates to:
  /// **'Let’s Create a Super Secret'**
  String get letsCreateSuperSecretPassword;

  /// No description provided for @createStrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password'**
  String get createStrongPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmPassword;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get enterPassword;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createPassword;

  /// No description provided for @verifyOTP.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOTP;

  /// No description provided for @weveSentVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a verification code to'**
  String get weveSentVerificationCode;

  /// No description provided for @pleaseCheck.
  ///
  /// In en, this message translates to:
  /// **'Please check and enter the 6 digit OTP for verification'**
  String get pleaseCheck;

  /// No description provided for @resendOTP.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP after'**
  String get resendOTP;

  /// No description provided for @sec.
  ///
  /// In en, this message translates to:
  /// **'sec'**
  String get sec;

  /// No description provided for @yourInformationSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your information has been saved successfully. You’re all set to continue using the app.'**
  String get yourInformationSavedSuccess;

  /// No description provided for @bringMe.
  ///
  /// In en, this message translates to:
  /// **'Bring me to Home'**
  String get bringMe;

  /// No description provided for @allSet.
  ///
  /// In en, this message translates to:
  /// **'All set 🎉'**
  String get allSet;

  /// No description provided for @gladToSee.
  ///
  /// In en, this message translates to:
  /// **'Glad to see you again'**
  String get gladToSee;

  /// No description provided for @backAgainAfter.
  ///
  /// In en, this message translates to:
  /// **'Back again after'**
  String get backAgainAfter;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @gladToSeeYouYa.
  ///
  /// In en, this message translates to:
  /// **'Glad to see you ya!'**
  String get gladToSeeYouYa;

  /// No description provided for @successfullyDone.
  ///
  /// In en, this message translates to:
  /// **'Successfully Done!'**
  String get successfullyDone;

  /// No description provided for @infoSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your information has been saved successfully. You’re all set to continue using the app.'**
  String get infoSavedSuccess;

  /// No description provided for @meetings.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get meetings;

  /// No description provided for @am.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get am;

  /// No description provided for @pm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get pm;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get goodMorning;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get goodEvening;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon'**
  String get goodAfternoon;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @swipeLeftToComplete.
  ///
  /// In en, this message translates to:
  /// **'Swipe from left to mark as complete'**
  String get swipeLeftToComplete;

  /// No description provided for @goToAllTasks.
  ///
  /// In en, this message translates to:
  /// **'Go to All Tasks'**
  String get goToAllTasks;

  /// No description provided for @weAreSettingThisUpForYou.
  ///
  /// In en, this message translates to:
  /// **'We’re setting this up for you!'**
  String get weAreSettingThisUpForYou;

  /// No description provided for @justAMin.
  ///
  /// In en, this message translates to:
  /// **'Just a min'**
  String get justAMin;

  /// No description provided for @hereHelpNotice.
  ///
  /// In en, this message translates to:
  /// **'I’m here to help you notice patterns in your life'**
  String get hereHelpNotice;

  /// No description provided for @letsBegin.
  ///
  /// In en, this message translates to:
  /// **'Let’s begin'**
  String get letsBegin;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @signUpNow.
  ///
  /// In en, this message translates to:
  /// **'Sign Up to our application now'**
  String get signUpNow;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Your password has been successfully changed!'**
  String get passwordChanged;

  /// No description provided for @loginAgain.
  ///
  /// In en, this message translates to:
  /// **'Log in again😊'**
  String get loginAgain;

  /// No description provided for @goToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Go to Sign In'**
  String get goToSignIn;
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
