import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:navigation/navigation.dart';

class LeisureActivityRouterImpl implements LeisureActivityRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  void navigateToNotifications(BuildContext context) => context.router.push(
        NotificationsScreenRoute(),
      );
}
