import 'package:auto_route/auto_route.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:work_study/work_study.dart';

class WorkStudyRouterImpl implements WorkStudyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToNotifications(BuildContext context) => context.router.push(NotificationsScreenRoute());

  @override
  Future<void> navigateToActivities({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  }) =>
      context.router.push(
        ActivitiesScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName,
        ),
      );

  @override
  Future<void> navigateToEvents({
    required BuildContext context,
    required int categoryId,
    required String categoryName,
  }) =>
      context.router.push(
        EventsScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName,
        ),
      );

  // replaceAll, а не replace: дашборд — корень залогиненного приложения, под
  // ним не должно остаться экрана, с которого сюда пришли.
  @override
  void navigateToHome({required BuildContext context, required bool skipVerify}) =>
      context.router.replaceAll([DashboardScreenRoute()]);

  @override
  Future<DateTime?> navigateToWorkCalendar(BuildContext context) =>
      context.router.push<DateTime>(WorkCalendarScreenRoute());

  @override
  Future<void> navigateToTasksInteraction(
    BuildContext context, {
    DateTime? initialDate,
  }) async {
    // Вход в ИИ — через гейт лимита: исчерпан → paywall.
    if (!await ensureAiAccess(context)) return;
    if (context.mounted) {
      await context.router.push(
        InteractionScreenRoute(
          categoryId: CategoryId.tasks,
          initialDate: initialDate,
        ),
      );
    }
  }
}
