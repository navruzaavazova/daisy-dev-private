import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:work_study/work_study.dart';

class WorkStudyRouterImpl implements WorkStudyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToActivities(BuildContext context) => context.router.push(
        ActivitiesScreenRoute(),
      );

  @override
  void navigateToEvents(BuildContext context) => context.router.push(
        EventsScreenRoute(),
      );

  @override
  void navigateToHome(BuildContext context) =>
      context.router.replace(HomeScreenRoute());
}
