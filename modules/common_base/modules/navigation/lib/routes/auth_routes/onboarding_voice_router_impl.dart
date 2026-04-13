import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class OnboardingVoiceRouterImpl implements OnboardingVoiceRouter {
  @override
  void navigateToInteract(BuildContext context) => context.router.push(
        InteractScreenRoute(),
      );
}
