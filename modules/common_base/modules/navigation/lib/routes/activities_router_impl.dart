import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/app_router.gr.dart';

class ActivitiesRouterImpl implements ActivitiesRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToWork(BuildContext context) => context.router.replace(
        WorkStudyScreenRoute(),
      );
}
