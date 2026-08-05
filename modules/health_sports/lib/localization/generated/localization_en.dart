// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get health => 'Health';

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

  @override
  String get welcomeToHealth => 'Welcome to Daisy Health';

  @override
  String get daisyHealthHelp =>
      'Daisy Health helps you monitor activity, sleep, nutrition, and more. Connect your devices and link to services to get started.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get connectFitnessPal => 'Connect your fitness pal';

  @override
  String get noDevicesFound =>
      'No devices found. Please Turn on Bluetooth and scan';

  @override
  String get linkServices => 'Link to services';

  @override
  String get connectService => 'Connect with service';

  @override
  String get addAccount => 'Add account';

  @override
  String get whoopFitness => 'Whoop Fitness';

  @override
  String get garminHealth => 'Garmin Health';

  @override
  String get appleHealth => 'Apple Health';

  @override
  String get healthPartnerDaisy => 'Health partner for Daisy';

  @override
  String get remove => 'Remove';

  @override
  String get lookingForDevices => 'Looking for devices...';

  @override
  String get exploreNature =>
      'Explore nature\'s beauty on our guided tours. From serene forests to breathtaking mountains, we offer experiences that rejuvenate the spirit. Join us for an adventure that combines relaxation and excitement for all!';

  @override
  String get availableDevices => 'Available devices will appear below.';

  @override
  String get scanAgain => 'Scan again';

  @override
  String get enterPairKey => 'Enter Pair Key';

  @override
  String get pairKeyDescription =>
      'Enter the pair key shown on your device to connect it to Daisy Health.';

  @override
  String get resendPairKeyAfter => 'Resend Pair key after';

  @override
  String get sec => 'sec';

  @override
  String get delete => 'Delete';

  @override
  String get overallBodyPerformance => 'Overall Body Performance';

  @override
  String get fit => 'Fit';

  @override
  String get yourDataFrom => 'Your data from';

  @override
  String get heartPressure => 'Heart pressure';

  @override
  String get bloodPressure => 'Blood pressure';

  @override
  String get tempo => 'Tempo';

  @override
  String get metabolicVitals => 'Metabolic Vitals';

  @override
  String get energy => 'Energy';

  @override
  String get dailyActivity => 'Daily Activity';

  @override
  String get totalTimeSpentToday => 'Total time spent today';

  @override
  String get mins => 'mins';

  @override
  String get kCal => 'Kcal';

  @override
  String get kCalBurned => 'KCAL Burned';

  @override
  String get miles => 'Miles';

  @override
  String get kcalBurned => 'Kcal Burned';

  @override
  String get linkToService => 'Link to service';

  @override
  String get linkToGarminDescription =>
      'To connect, enter the email for the account you use with Garmin. If you don\'t know it, we can help!';

  @override
  String get linkToWhoopDescription =>
      'To connect, enter the email for the account you use with Whoop. If you don\'t know it, we can help!';

  @override
  String get linkToAppleDescription =>
      'To connect, enter the email for the account you use with Apple. If you don\'t know it, we can help!';

  @override
  String get email => 'Email';

  @override
  String get connect => 'Connect';

  @override
  String get accountLinkedSuccessfully =>
      'Account has been linked successfully!';

  @override
  String get goToDashboard => 'Go to Dashbaord';

  @override
  String get allSet => 'All set 🎉';

  @override
  String get accountDontLinked => 'Account doesn\'t linked 😔';

  @override
  String get tryAgain => 'Try again later';

  @override
  String get connectionPending =>
      'Under review. You can check the device status in the devices list.';

  @override
  String get bluetoothDisabled =>
      'Bluetooth is disabled. Please enable Bluetooth to scan for devices.';

  @override
  String get enableBluetoothInSettings =>
      'Please enable Bluetooth in your device settings to scan for devices.';

  @override
  String get ok => 'OK';

  @override
  String get enableBluetooth => 'Enable Bluetooth';

  @override
  String get accountLinked => 'Account linked';

  @override
  String get healthConnectRequired => 'Health Connect required';

  @override
  String get healthConnectNotInstalled =>
      'Google Fit data is provided through Health Connect. Install it from Google Play to link your activity.';

  @override
  String get healthConnectUpdateRequired => 'Health Connect update required';

  @override
  String get healthConnectOutdated =>
      'Your Health Connect version is outdated. Update it from Google Play to link your activity.';

  @override
  String get install => 'Install';

  @override
  String get update => 'Update';

  @override
  String get googleFit => 'Google Fit';

  @override
  String get syncOn => 'Sync on';

  @override
  String get syncOff => 'Sync off';
}
