import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart' show CategoryId;
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class HomeRouterImpl implements HomeRouter {
  // Все входы в ИИ (интеракция + legacy voice-CRUD) проходят через гейт
  // лимита: исчерпан — paywall, покупка пускает дальше.
  @override
  void navigateToAssistant(BuildContext context) async {
    if (!await ensureAiAccess(context)) return;
    if (context.mounted) context.router.push(VoiceScreenRoute());
  }

  @override
  void navigateToInteraction(BuildContext context) async {
    if (!await ensureAiAccess(context)) return;
    if (context.mounted) context.router.push(InteractionScreenRoute());
  }

  @override
  void navigateToAiSummary(BuildContext context) =>
      context.router.push(AiSummaryScreenRoute());

  @override
  void navigateToInteractionCategory(
    BuildContext context,
    CategoryId categoryId,
  ) async {
    if (!await ensureAiAccess(context)) return;
    if (context.mounted) {
      context.router.push(InteractionScreenRoute(categoryId: categoryId));
    }
  }

  @override
  void navigateToFinance(BuildContext context, {bool isNewUser = false}) => context.router.push(
        MoneyScreenRoute(isNewUser: isNewUser),
      );

  @override
  Future<void> navigateToFinanceAddGoal(BuildContext context) async {
    if (!await ensureAiAccess(context)) return;
    if (!context.mounted) return;
    // Drop the user straight into goal creation…
    await context.router.push(
      InteractionScreenRoute(categoryId: CategoryId.finance),
    );
    if (!context.mounted) return;
    // …then land them on the finance dashboard whether they completed the goal
    // or backed out. Consume the one-time welcome first — entering this way is a
    // deliberate onboarding, so the welcome screen shouldn't interrupt.
    await GetIt.instance<LocalStorage>().setBool(LocalStorageKey.hasSeenFinanceWelcome, true);
    if (!context.mounted) return;
    context.router.push(MoneyScreenRoute());
  }

  @override
  void navigateToHealth({
    required BuildContext context,
    required bool isNewUser,
  }) =>
      context.router.push(
        HealthScreenRoute(isNewUser: isNewUser),
      );

  @override
  void navigateToFamily(BuildContext context) => context.router.push(
        FamilyScreenRoute(),
      );

  @override
  void navigateToLeisure(BuildContext context) => context.router.push(
        LeisureScreenRoute(),
      );

  @override
  void navigateToWork(BuildContext context) => context.router.push(
        WorkStudyScreenRoute(),
      );

  @override
  void navigateToAccount(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  void navigateToEventDetail(BuildContext context, int eventId) => context.router.push(
        EventDetailScreenRoute(eventId: eventId),
      );

  @override
  void navigateToPersonDetail(
    BuildContext context, {
    required int personId,
    required String title,
  }) =>
      context.router.push(
        PersonDetailScreenRoute(personId: personId, title: title),
      );

  @override
  void navigateToHome(BuildContext context) => context.router.push(
        HomeScreenRoute(skipVerify: true),
      );

  @override
  void navigateToSignIn(BuildContext context) => context.router.replaceAll(
        [
          SignInScreenRoute(),
        ],
      );

  @override
  void navigateToHistoryAndReports(BuildContext context) => context.router.push(
        ReportScreenRoute(),
      );

  @override
  void navigateToLogout(BuildContext context) => context.router.replaceAll([
        StartScreenRoute(),
      ]);

  @override
  void navigateToSubscription(BuildContext context) => openDaisySubscription(context);

  @override
  void back(BuildContext context) => context.router.pop();
}
