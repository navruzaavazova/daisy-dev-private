import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class AddEventRouterImpl implements AddEventRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToEvents({
    required BuildContext context,
    required int categoryId,
     required String categoryName,

  }) =>
      context.router.replace(
        EventsScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName

        ),
      );
}
