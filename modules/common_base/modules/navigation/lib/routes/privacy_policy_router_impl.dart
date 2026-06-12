import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyRouterImpl implements PrivacyPolicyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
