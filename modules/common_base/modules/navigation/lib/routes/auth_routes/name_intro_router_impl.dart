import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class NameIntroRouterImpl implements NameIntroRouter {
  @override
  void navigateToNameField(BuildContext context) => context.router.replace(
        NameFieldScreenRoute(),
      );
}
