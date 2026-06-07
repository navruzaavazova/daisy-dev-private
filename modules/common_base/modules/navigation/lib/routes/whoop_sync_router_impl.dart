import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class WhoopSyncRouterImpl implements WhoopSyncRouter {
  @override
  Future<void> navigateToWhoopWebView(BuildContext context, String url) =>
      context.router.push(GarminWebViewScreenRoute(url: url));

  @override
  void back(BuildContext context) => context.router.pop(true);
}
