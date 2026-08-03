import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/app_router.gr.dart';
import 'package:reports/reports.dart';

class ReportRouterImpl implements ReportRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToHistory(BuildContext context) {
    // TODO: implement navigateToHistory
  }

  @override
  void navigateToProfile(BuildContext context) => context.router.push(AccountOptionsScreenRoute());

  @override
  void navigateToHome(BuildContext context) => context.router.replaceAll([HomeScreenRoute(skipVerify: true)]);
}
