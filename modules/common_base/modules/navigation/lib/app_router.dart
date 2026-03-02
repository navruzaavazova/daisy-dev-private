import 'package:auto_route/auto_route.dart';
import 'package:navigation/navigation.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Wrapper,Route',
)
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  @override
  final List<AutoRoute> routes = [
    AutoRoute(
      page: SplashScreenRoute.page,
      path: RoutesPath.splash,
      initial: true,
    ),
    AutoRoute(
      page: SignInScreenRoute.page,
      path: RoutesPath.signIn,
    ),
    AutoRoute(
      page: SignUpScreenRoute.page,
      path: RoutesPath.signUp,
    ),
    AutoRoute(
      page: StartScreenRoute.page,
      path: RoutesPath.start,
    ),
    AutoRoute(
      page: HomeScreenRoute.page,
      path: RoutesPath.home,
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
    AutoRoute(
      page: EmailSentScreenRoute.page,
      path: RoutesPath.emailSent,
    ),
    AutoRoute(
      page: WorkStudyScreenRoute.page,
      path: RoutesPath.workStudy,
    ),
    AutoRoute(
      page: FamilyScreenRoute.page,
      path: RoutesPath.family,
    ),
    AutoRoute(
      page: AccountOptionsScreenRoute.page,
      path: RoutesPath.accountOptions,
    ),
    AutoRoute(
      page: MoneyScreenRoute.page,
      path: RoutesPath.money,
    ),
    AutoRoute(
      page: MoneyTransactionScreenRoute.page,
      path: RoutesPath.moneyTransaction,
    ),
    AutoRoute(
      page: MoneyUpcomingScreenRoute.page,
      path: RoutesPath.moneyUpcoming,
    ),
    AutoRoute(
      page: HealthScreenRoute.page,
      path: RoutesPath.health,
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
    AutoRoute(
      page: PaymentResultScreenRoute.page,
      path: RoutesPath.paymentResult,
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
      page: WelcomeScreenRoute.page,
      path: RoutesPath.onboardingWelcome,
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
  ];
}
