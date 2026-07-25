import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';

class LeisureRouterImpl implements LeisureRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  Future<void> navigateToLeisureActivity({
    required BuildContext context,
    required categoryId,
    required categoryName,
  }) =>
      context.router.push(
        ActivitiesScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName,
        ),
      );

  @override
  Future<void> navigateToLeisureActivities(BuildContext context) =>
      context.router.push(
        const LeisureActivityScreenRoute(),
      );

  @override
  Future<void> navigateToEvents({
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
}
