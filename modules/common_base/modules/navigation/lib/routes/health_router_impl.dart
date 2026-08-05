import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class HealthRouterImpl implements HealthRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToNotifications(BuildContext context) => context.router.push(NotificationsScreenRoute());

  @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  void navigateToCreateHealthRecord({
    required BuildContext context,
    required int activityId,
  }) =>
      context.router.push(
        CreateHealthRecordScreenRoute(
          activityId: activityId,
        ),
      );

  @override
  void navigateToHealthRecords({
    required BuildContext context,
    required int activityId,
    required int user,
  }) =>
      context.router.push(
        HealthRecordsScreenRoute(activityId: activityId, user: user),
      );

  @override
  void navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  }) =>
      context.router.push(
        EventsScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName,
        ),
      );

  @override
  void navigateToActivities({required BuildContext context, required int categoryId, required String categoryName}) =>
      context.router.push(ActivitiesScreenRoute(
        categoryId: categoryId,
        categoryName: categoryName,
      ));

  @override
  void navigateToHealthConnection(BuildContext context) => context.router.push(
        HealthConnectionScreenRoute(),
      );

  // replaceAll, а не replace: дашборд — корень залогиненного приложения, под
  // ним не должно остаться экрана, с которого сюда пришли.
  @override
  void navigateToHome({required BuildContext context, required skipVerify}) => context.router.replaceAll([
        DashboardScreenRoute(),
      ]);
}
