import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:notification/notification.dart';

class NotificationsRouterImpl implements NotificationsRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void openDeepLink(BuildContext context, String deepLink) =>
      context.router.pushPath(deepLink);
}
