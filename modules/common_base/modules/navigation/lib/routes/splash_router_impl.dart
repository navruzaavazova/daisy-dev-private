import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/app_router.gr.dart';

class SplashRouterImpl implements SplashRouter {
  @override
  void navigateToSignUpScreen(BuildContext context) => context.router.replace(
        SignUpScreenRoute(),
      );
}
