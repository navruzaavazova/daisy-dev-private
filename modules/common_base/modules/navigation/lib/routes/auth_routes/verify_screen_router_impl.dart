import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class VerifyScreenRouterImpl implements VerifyScreenRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToInfoSaved(BuildContext context) => context.router.push(
        InfoSavedScreenRoute(),
      );
}
