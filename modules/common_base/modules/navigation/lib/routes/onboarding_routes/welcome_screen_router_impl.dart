import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class WelcomeScreenRouterImpl implements WelcomeScreenRouter {
  @override
  void navigateToVideo(BuildContext context) => context.router.push(
        VideoScreenRoute(),
      );
}
