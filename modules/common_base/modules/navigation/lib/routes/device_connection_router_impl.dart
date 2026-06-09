import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class DeviceConnectionRouterImpl implements DeviceConnectionRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToWebView(BuildContext context) {}
}
