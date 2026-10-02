import 'package:auto_route/auto_route.dart';
import 'package:navigation/navigation.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Wrapper,Route',
)
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  // CustomRoute без transitionsBuilder не даёт свайп назад от левого края.
  // Где он нужен (модули с дашборда, terms/privacy) — CupertinoRoute.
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
    CustomRoute(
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
    CustomRoute(
      page: HomeScreenRoute.page,
      path: RoutesPath.home,
    ),
    CustomRoute(
      page: AiSummaryScreenRoute.page,
      path: RoutesPath.aiSummary,
    ),
    CustomRoute(
      page: DashboardScreenRoute.page,
      path: RoutesPath.dashboard,
    ),
    CustomRoute(
      page: ForgotPasswordScreenRoute.page,
      path: RoutesPath.forgotPassword,
    ),
    CustomRoute(
      page: VerifyOtpScreenRoute.page,
      path: RoutesPath.verifyOtp,
    ),
    CustomRoute(
      page: ResetPasswordScreenRoute.page,
      path: RoutesPath.resetPassword,
    ),
    CustomRoute(
      page: CreateAccountScreenRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      path: RoutesPath.createAccount,
    ),
    CustomRoute(
      page: NameIntroScreenRoute.page,
      path: RoutesPath.nameIntro,
    ),
    CustomRoute(
      page: WelcomeUserScreenRoute.page,
      path: RoutesPath.welcomeUser,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute(
      page: NameFieldScreenRoute.page,
      path: RoutesPath.nameField,
    ),
    CustomRoute(
      page: OnboardingVoiceScreenRoute.page,
      path: RoutesPath.onboardingVoice,
    ),
    CustomRoute(
      page: InteractScreenRoute.page,
      path: RoutesPath.interact,
    ),
    CustomRoute(
      page: SetPasswordScreenRoute.page,
      path: RoutesPath.setPassword,
    ),
    CustomRoute(
      page: VerifyScreenRoute.page,
      path: RoutesPath.verify,
    ),
    CustomRoute(
      page: InfoSavedScreenRoute.page,
      path: RoutesPath.infoSaved,
    ),
    CupertinoRoute(
      page: WorkStudyScreenRoute.page,
      path: RoutesPath.workStudy,
    ),
    CustomRoute(
      page: WorkCalendarScreenRoute.page,
      path: RoutesPath.workCalendar,
    ),
    CupertinoRoute(
      page: FamilyScreenRoute.page,
      path: RoutesPath.family,
    ),
    CustomRoute(
      page: PlanMeetUpScreenRoute.page,
      path: RoutesPath.planMeetUp,
    ),
    CustomRoute(
      page: RecentInteractionsScreenRoute.page,
      path: RoutesPath.recentInteractions,
    ),
    CustomRoute(
      page: CategoryDetailScreenRoute.page,
      path: RoutesPath.categoryDetail,
    ),
    CustomRoute(
      page: AddPersonScreenRoute.page,
      path: RoutesPath.addPerson,
    ),
    CustomRoute(
      page: PersonDetailScreenRoute.page,
      path: RoutesPath.personDetail,
    ),
    CustomRoute(
      page: EventDetailScreenRoute.page,
      path: RoutesPath.eventDetail,
    ),
    CustomRoute(
      page: EventsListScreenRoute.page,
      path: RoutesPath.eventsList,
    ),
    CustomRoute(
      page: AccountOptionsScreenRoute.page,
      path: RoutesPath.accountOptions,
    ),
    CustomRoute(
      page: SettingsScreenRoute.page,
      path: RoutesPath.settings,
    ),
    CupertinoRoute(
      page: PrivacyPolicyScreenRoute.page,
      path: RoutesPath.privacyPolicy,
    ),
    CustomRoute(
      page: HelpSupportScreenRoute.page,
      path: RoutesPath.helpSupport,
    ),
    CupertinoRoute(
      page: MoneyScreenRoute.page,
      path: RoutesPath.money,
    ),
    CupertinoRoute(
      page: HealthScreenRoute.page,
      path: RoutesPath.health,
    ),
    CustomRoute(
      page: HealthConnectionScreenRoute.page,
      path: RoutesPath.healthConnection,
    ),
    CustomRoute(
      page: DeviceConnectionScreenRoute.page,
      path: RoutesPath.deviceConnection,
    ),
    CustomRoute(
      page: GarminWebViewScreenRoute.page,
      path: RoutesPath.garminWebView,
    ),
    CustomRoute(
      page: BluetoothSearchScreenRoute.page,
      path: RoutesPath.bluetoothSearch,
    ),
    CustomRoute(
      page: BluetoothPairingScreenRoute.page,
      path: RoutesPath.bluetoothPairing,
    ),
    CupertinoRoute(
      page: LeisureScreenRoute.page,
      path: RoutesPath.leisure,
    ),
    CustomRoute(
      page: LeisureActivityScreenRoute.page,
      path: RoutesPath.leisureActivity,
    ),
    CustomRoute(
      page: UpgradePlanScreenRoute.page,
      path: RoutesPath.upgradePlan,
    ),
    CustomRoute(
      page: SubscriptionStatusScreenRoute.page,
      path: RoutesPath.subscriptionStatus,
    ),
    CustomRoute(
      page: PaymentResultScreenRoute.page,
      path: RoutesPath.paymentResult,
    ),
    CustomRoute(
      page: HelloDaisyProScreenRoute.page,
      path: RoutesPath.helloDaisyPro,
    ),
    CustomRoute(
      page: EventsScreenRoute.page,
      path: RoutesPath.events,
    ),
    CustomRoute(
      page: AddEventScreenRoute.page,
      path: RoutesPath.addEvent,
    ),
    CustomRoute(
      page: ActivitiesScreenRoute.page,
      path: RoutesPath.activities,
    ),
    CustomRoute(
      page: CalendarScreenRoute.page,
      path: RoutesPath.calendar,
    ),
    CustomRoute(
      page: InteractionScreenRoute.page,
      path: RoutesPath.interaction,
    ),
    CustomRoute(
      page: InteractionsScreenRoute.page,
      path: RoutesPath.interactions,
    ),
    CustomRoute(
      page: CreateHealthRecordScreenRoute.page,
      path: RoutesPath.interactions,
    ),
    CustomRoute(
      page: HealthRecordsScreenRoute.page,
      path: RoutesPath.interactions,
    ),
    CustomRoute(
      page: ReportScreenRoute.page,
      path: RoutesPath.reports,
    ),
    CustomRoute(
      page: GoogleCalendarScreenRoute.page,
      path: RoutesPath.googleCalendar,
    ),
    CustomRoute(
      page: HealthProviderScreenRoute.page,
      path: RoutesPath.healthProvider,
    ),
    CustomRoute(
      page: EditProfileScreenRoute.page,
      path: RoutesPath.editProfile,
    ),
    CustomRoute(
      page: VideoScreenRoute.page,
      path: RoutesPath.onboardingVideo,
    ),
    CustomRoute(
      page: ListScreenRoute.page,
      path: RoutesPath.onboardingList,
    ),
    CustomRoute(
      page: MicAccessScreenRoute.page,
      path: RoutesPath.onboardingMicAccess,
    ),
    CupertinoRoute(
      page: TermsPolicyScreenRoute.page,
      path: RoutesPath.onboardingTermsPolicy,
    ),
    CustomRoute(
      page: VoiceScreenRoute.page,
      path: RoutesPath.voice,
    ),
    CustomRoute(
      page: NotificationsScreenRoute.page,
      path: RoutesPath.notifications,
    ),
  ];
}
