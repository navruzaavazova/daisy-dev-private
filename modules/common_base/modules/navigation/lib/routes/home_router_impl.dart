import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:navigation/navigation.dart';

class HomeRouterImpl implements HomeRouter {
  @override
  void navigateToAssistant(BuildContext context) {
    // TODO: implement navigateToAssistant
  }

  @override
  void navigateToFinance(BuildContext context) {
    // TODO: implement navigateToFinance
  }

  @override
  void navigateToHealth(BuildContext context) {
    // TODO: implement navigateToHealth
  }

  @override
  void navigateToFamily(BuildContext context) => context.router.push(
        FamilyScreenRoute(),
      );

  @override
  void navigateToLeisure(BuildContext context) {
    // TODO: implement navigateToLeisure
  }

  @override
  void navigateToWork(BuildContext context) => context.router.push(
        WorkStudyScreenRoute(),
      );

  @override
  void navigateToAccount(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );
}
