import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SignInRouterImpl implements SignInRouter {
  @override
  void navigateToMainScreen(
          {required BuildContext context, required bool skipVerify}) =>
      // replaceAll, а не replace: replace снимает только верхний роут, и весь
      // стек онбординга/авторизации остаётся снизу — back с Home возвращал на
      // sign_in. Home — корень залогиненного приложения, под ним ничего быть
      // не должно.
      context.router.replaceAll([
        HomeScreenRoute(
          skipVerify: skipVerify,
        ),
      ]);

  @override
  void navigateToSignUp(BuildContext context) => context.router.replace(
        SignUpScreenRoute(),
      );

  @override
  void navigateToForgotPassword(BuildContext context) => context.router.push(
        ForgotPasswordScreenRoute(),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
