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

  @override
  Future<void> navigateToAddEvent({
    required BuildContext context,
    required int categoryId,
  }) =>
      context.router.push(
        AddEventScreenRoute(
          categoryId: categoryId,
        ),
      );

  @override
  Future<void> navigateToInteractions(BuildContext context) =>
      context.router.push(
        InteractionsScreenRoute(),
      );

  @override
  Future<void> navigateToPlanMeetUp(BuildContext context) =>
      context.router.push(
        PlanMeetUpScreenRoute(),
      );

  @override
  Future<void> navigateToCategoryDetail({
    required BuildContext context,
    required int groupId,
    required String title,
  }) =>
      context.router.push(
        CategoryDetailScreenRoute(groupId: groupId, title: title),
      );

  @override
  Future<void> navigateToEventDetail({
    required BuildContext context,
    required int eventId,
  }) =>
      context.router.push(
        EventDetailScreenRoute(eventId: eventId),
      );

  @override
  Future<void> navigateToEventsList(BuildContext context) =>
      context.router.push(EventsListScreenRoute());
}
