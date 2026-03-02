import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class MicAccessRouterImpl implements MicAccessRouter {
  @override
  void navigateToTermsPolicy(BuildContext context) => context.router.push(
        TermsPolicyScreenRoute(),
      );
}
