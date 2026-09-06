import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class HelpSupportRouterImpl implements HelpSupportRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToPrivacyPolicy(BuildContext context) => context.router.push(PrivacyPolicyScreenRoute());
}
