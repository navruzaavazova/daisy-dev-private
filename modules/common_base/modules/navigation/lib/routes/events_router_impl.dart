import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class EventsRouterImpl implements EventsRouter {
  @override
  void navigateToAddEvent({
    required BuildContext context,
    required bool isEdit,
    required int categoryId,
    int? eventId,
  }) =>
      context.router.push(
        AddEventScreenRoute(
          isEdit: isEdit,
          categoryId: categoryId,
          eventId: eventId,
        ),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToWork(BuildContext context) => context.router.replace(
        WorkStudyScreenRoute(),
      );
}
