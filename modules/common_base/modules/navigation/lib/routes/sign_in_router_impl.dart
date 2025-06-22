import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class SignInRouterImpl implements SignInRouter {
  @override
  void navigateToMainScreen(BuildContext context) => context.router.replacePath();
}
