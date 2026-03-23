import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class BackAgainRouterImpl implements BackAgainRouter {
  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );
}
