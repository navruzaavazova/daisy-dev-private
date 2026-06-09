import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class GarminSyncRouterImpl implements GarminSyncRouter {
  @override
  Future<void> navigateToGarminWebView(BuildContext context, String url) =>
      context.router.push(GarminWebViewScreenRoute(url: url));

  @override
  void back(BuildContext context) => context.router.pop(true);

  @override
  void navigateToHealthDashboard(BuildContext context) => context.router.replace(HealthScreenRoute(
        isNewUser: false,
      ));
}
