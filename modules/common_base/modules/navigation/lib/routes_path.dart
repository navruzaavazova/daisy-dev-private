abstract class RoutesPath {
  static const String splash = '/splash';
  static const String signIn = '/signIn';
  static const String signUp = '/signUp';
  static const String start = '/start';
  static const String createAccount = '/createAccount';
  static const String backAgain = '/backAgain';

  /// Экран AI-саммари. Больше не корневой: открывается поверх [dashboard].
  static const String home = '/home';

  /// Цветочный дашборд — корень залогиненного приложения.
  static const String dashboard = '/dashboard';
  static const String aiSummary = '/aiSummary';

  static const String forgotPassword = '/forgotPassword';
  static const String verifyOtp = '/verifyOtp';
  static const String resetPassword = '/resetPassword';
  static const String emailSent = '/emailSent';

  static const String nameIntro = '/nameIntro';
  static const String nameField = '/nameField';
  static const String welcomeUser = '/welcomeUser';
  static const String onboardingVoice = '/onboardingVoice';
  static const String interact = '/interact';
  static const String setPassword = '/setPassword';
  static const String verify = '/verify';
  static const String infoSaved = '/infoSaved';

  static const String workStudy = '/workStudy';
  static const String workCalendar = '/work/calendar';
  static const String family = '/family';
  static const String planMeetUp = '/planMeetUp';
  static const String recentInteractions = '/recentInteractions';
  static const String categoryDetail = '/categoryDetail';
  static const String addPerson = '/addPerson';
  static const String personDetail = '/personDetail';
  static const String eventDetail = '/eventDetail';
  static const String eventsList = '/eventsList';
  static const String interaction = '/interaction';
  static const String interactions = '/interactions';

  static const String accountOptions = '/accountOptions';
  static const String editProfile = '/editProfile';
  static const String settings = '/settings';
  static const String privacyPolicy = '/privacyPolicy';
  static const String helpSupport = '/helpSupport';

  static const String money = '/money';
  static const String moneyTransaction = '/moneyTransaction';
  static const String moneyUpcoming = '/moneyUpcoming';

  static const String leisure = '/leisure';
  static const String leisureActivity = '/leisureActivity';

  static const String health = '/health';
  static const String healthConnection = '/healthConnection';
  static const String deviceConnection = '/deviceConnection';
  static const String bluetoothSearch = '/bluetoothSearch';
  static const String bluetoothPairing = '/bluetoothPairing';
  static const String garminWebView = '/garminWebView';

  static const String subscriptionStatus = '/subscriptionStatus';
  static const String upgradePlan = '/upgradePlan';
  static const String paymentResult = '/paymentResult';
  static const String helloDaisyPro = '/helloDaisyPro';

  static const String events = '/events';
  static const String addEvent = '/addEvent';
  static const String activities = '/activities';

  static const String calendar = '/calendar';
  static const String createHealthRecord = '/createHealthRecord';
  static const String healthRecords = '/healthRecords';

  static const String reports = '/reports';

  static const String googleCalendar = "/googleCalendar";

  static const String healthProvider = '/healthProvider';

  static const String onboardingWelcome = '/onboardingWelcome';
  static const String onboardingVideo = '/onboardingVideo';
  static const String onboardingList = '/onboardingList';
  static const String onboardingMicAccess = '/onboardingMicAccess';
  static const String onboardingTermsPolicy = '/onboardingTermsPolicy';
  static const String voice = '/voice';

  static const String notifications = '/notifications';

  /// Hidden demo, registered only with `FeatureFlags.geofenceDemo`.
  static const String geofenceDemo = '/geofenceDemo';
}
