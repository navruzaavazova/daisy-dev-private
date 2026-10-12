import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:navigation/navigation.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Wrapper,Route',
)
class AppRouter extends RootStackRouter {
  /// Cupertino по умолчанию — ради свайпа назад от левого края на всех экранах.
  /// CustomRoute (без свайпа) оставлен только там, где назад идти некуда или
  /// нельзя: корневые экраны, экраны-результаты и экраны с fadeIn.
  @override
  RouteType get defaultRouteType => const RouteType.cupertino();

  @override
  final List<AutoRoute> routes = [
    CustomRoute(
      page: SplashScreenRoute.page,
      initial: true,
      path: RoutesPath.splash,
    ),
    CustomRoute(
      page: WelcomeScreenRoute.page,
      path: RoutesPath.onboardingWelcome,
    ),
    CustomRoute(
      page: BackAgainScreenRoute.page,
      path: RoutesPath.backAgain,
    ),
    AutoRoute(
      page: SignInScreenRoute.page,
      path: RoutesPath.signIn,
    ),
    CustomRoute(
      page: SignUpScreenRoute.page,
      path: RoutesPath.signUp,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute(
      page: StartScreenRoute.page,
      path: RoutesPath.start,
    ),
    AutoRoute(
      page: HomeScreenRoute.page,
      path: RoutesPath.home,
    ),
    AutoRoute(
      page: AiSummaryScreenRoute.page,
      path: RoutesPath.aiSummary,
    ),
    CustomRoute(
      page: DashboardScreenRoute.page,
      path: RoutesPath.dashboard,
    ),
    AutoRoute(
      page: ForgotPasswordScreenRoute.page,
      path: RoutesPath.forgotPassword,
    ),
    AutoRoute(
      page: VerifyOtpScreenRoute.page,
      path: RoutesPath.verifyOtp,
    ),
    AutoRoute(
      page: ResetPasswordScreenRoute.page,
      path: RoutesPath.resetPassword,
    ),
    CustomRoute(
      page: CreateAccountScreenRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      path: RoutesPath.createAccount,
    ),
    AutoRoute(
      page: NameIntroScreenRoute.page,
      path: RoutesPath.nameIntro,
    ),
    CustomRoute(
      page: WelcomeUserScreenRoute.page,
      path: RoutesPath.welcomeUser,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    AutoRoute(
      page: NameFieldScreenRoute.page,
      path: RoutesPath.nameField,
    ),
    AutoRoute(
      page: OnboardingVoiceScreenRoute.page,
      path: RoutesPath.onboardingVoice,
    ),
    AutoRoute(
      page: InteractScreenRoute.page,
      path: RoutesPath.interact,
    ),
    AutoRoute(
      page: SetPasswordScreenRoute.page,
      path: RoutesPath.setPassword,
    ),
    AutoRoute(
      page: VerifyScreenRoute.page,
      path: RoutesPath.verify,
    ),
    CustomRoute(
      page: InfoSavedScreenRoute.page,
      path: RoutesPath.infoSaved,
    ),
    AutoRoute(
      page: WorkStudyScreenRoute.page,
      path: RoutesPath.workStudy,
    ),
    // Календарь work — без cupertino-перехода и свайпа, как было до DA-64.
    CustomRoute(
      page: WorkCalendarScreenRoute.page,
      path: RoutesPath.workCalendar,
    ),
    AutoRoute(
      page: FamilyScreenRoute.page,
      path: RoutesPath.family,
    ),
    AutoRoute(
      page: PlanMeetUpScreenRoute.page,
      path: RoutesPath.planMeetUp,
    ),
    AutoRoute(
      page: RecentInteractionsScreenRoute.page,
      path: RoutesPath.recentInteractions,
    ),
    AutoRoute(
      page: CategoryDetailScreenRoute.page,
      path: RoutesPath.categoryDetail,
    ),
    AutoRoute(
      page: AddPersonScreenRoute.page,
      path: RoutesPath.addPerson,
    ),
    AutoRoute(
      page: PersonDetailScreenRoute.page,
      path: RoutesPath.personDetail,
    ),
    AutoRoute(
      page: EventDetailScreenRoute.page,
      path: RoutesPath.eventDetail,
    ),
    AutoRoute(
      page: EventsListScreenRoute.page,
      path: RoutesPath.eventsList,
    ),
    AutoRoute(
      page: AccountOptionsScreenRoute.page,
      path: RoutesPath.accountOptions,
    ),
    AutoRoute(
      page: SettingsScreenRoute.page,
      path: RoutesPath.settings,
    ),
    AutoRoute(
      page: PrivacyPolicyScreenRoute.page,
      path: RoutesPath.privacyPolicy,
    ),
    AutoRoute(
      page: HelpSupportScreenRoute.page,
      path: RoutesPath.helpSupport,
    ),
    AutoRoute(
      page: MoneyScreenRoute.page,
      path: RoutesPath.money,
    ),
    AutoRoute(
      page: HealthScreenRoute.page,
      path: RoutesPath.health,
    ),
    AutoRoute(
      page: HealthConnectionScreenRoute.page,
      path: RoutesPath.healthConnection,
    ),
    AutoRoute(
      page: DeviceConnectionScreenRoute.page,
      path: RoutesPath.deviceConnection,
    ),
    AutoRoute(
      page: GarminWebViewScreenRoute.page,
      path: RoutesPath.garminWebView,
    ),
    AutoRoute(
      page: BluetoothSearchScreenRoute.page,
      path: RoutesPath.bluetoothSearch,
    ),
    AutoRoute(
      page: BluetoothPairingScreenRoute.page,
      path: RoutesPath.bluetoothPairing,
    ),
    AutoRoute(
      page: LeisureScreenRoute.page,
      path: RoutesPath.leisure,
    ),
    AutoRoute(
      page: LeisureActivityScreenRoute.page,
      path: RoutesPath.leisureActivity,
    ),
    AutoRoute(
      page: UpgradePlanScreenRoute.page,
      path: RoutesPath.upgradePlan,
    ),
    AutoRoute(
      page: SubscriptionStatusScreenRoute.page,
      path: RoutesPath.subscriptionStatus,
    ),
    CustomRoute(
      page: PaymentResultScreenRoute.page,
      path: RoutesPath.paymentResult,
    ),
    AutoRoute(
      page: HelloDaisyProScreenRoute.page,
      path: RoutesPath.helloDaisyPro,
    ),
    AutoRoute(
      page: EventsScreenRoute.page,
      path: RoutesPath.events,
    ),
    AutoRoute(
      page: AddEventScreenRoute.page,
      path: RoutesPath.addEvent,
    ),
    AutoRoute(
      page: ActivitiesScreenRoute.page,
      path: RoutesPath.activities,
    ),
    AutoRoute(
      page: CalendarScreenRoute.page,
      path: RoutesPath.calendar,
    ),
    AutoRoute(
      page: InteractionScreenRoute.page,
      path: RoutesPath.interaction,
    ),
    AutoRoute(
      page: InteractionsScreenRoute.page,
      path: RoutesPath.interactions,
    ),
    AutoRoute(
      page: CreateHealthRecordScreenRoute.page,
      path: RoutesPath.interactions,
    ),
    AutoRoute(
      page: HealthRecordsScreenRoute.page,
      path: RoutesPath.interactions,
    ),
    AutoRoute(
      page: ReportScreenRoute.page,
      path: RoutesPath.reports,
    ),
    AutoRoute(
      page: GoogleCalendarScreenRoute.page,
      path: RoutesPath.googleCalendar,
    ),
    AutoRoute(
      page: HealthProviderScreenRoute.page,
      path: RoutesPath.healthProvider,
    ),
    AutoRoute(
      page: EditProfileScreenRoute.page,
      path: RoutesPath.editProfile,
    ),
    AutoRoute(
      page: VideoScreenRoute.page,
      path: RoutesPath.onboardingVideo,
    ),
    AutoRoute(
      page: ListScreenRoute.page,
      path: RoutesPath.onboardingList,
    ),
    AutoRoute(
      page: MicAccessScreenRoute.page,
      path: RoutesPath.onboardingMicAccess,
    ),
    AutoRoute(
      page: TermsPolicyScreenRoute.page,
      path: RoutesPath.onboardingTermsPolicy,
    ),
    AutoRoute(
      page: VoiceScreenRoute.page,
      path: RoutesPath.voice,
    ),
    AutoRoute(
      page: NotificationsScreenRoute.page,
      path: RoutesPath.notifications,
    ),
    // Hidden demo: registered only with --dart-define=GEOFENCE_DEMO=true.
    // CustomRoute: no cupertino edge-swipe fighting the map pan gesture.
    if (FeatureFlags.geofenceDemo)
      CustomRoute(
        page: GeofenceDemoScreenRoute.page,
        path: RoutesPath.geofenceDemo,
      ),
  ];
}
