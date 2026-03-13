import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class TermsPolicyScreenRouterImpl implements TermsPolicyScreenRouter {
  @override
  void navigateToSignUp(BuildContext context) => context.router.push(
        WelcomeSignScreenRoute(),
      );
}
