import 'package:auto_route/auto_route.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class FamilyRouterImpl implements FamilyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  void navigateToActivities({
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
  void navigateToEvents({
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

  @override
  void navigateToAddEvent({
    required BuildContext context,
    required int categoryId,
  }) =>
      context.router.push(
        AddEventScreenRoute(
          categoryId: categoryId,
        ),
      );

  @override
  void navigateToInteractions(BuildContext context) => context.router.push(
        InteractionsScreenRoute(),
      );
}
