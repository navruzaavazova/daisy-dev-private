import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class VideoScreenRouterImpl implements VideoScreenRouter {
  @override
  void navigateToList(BuildContext context) => context.router.push(
        ListScreenRoute(),
      );

  @override
  void navigateToHome(BuildContext context) => context.router.replaceAll([
        HomeScreenRoute(skipVerify: true),
      ]);
}
