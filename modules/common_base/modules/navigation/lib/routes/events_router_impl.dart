import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class EventsRouterImpl implements EventsRouter {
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
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToWork(BuildContext context) => context.router.replace(
        WorkStudyScreenRoute(),
      );
}
