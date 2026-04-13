import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class OnboardingVoiceScreenWrapper extends StatelessWidget {
  const OnboardingVoiceScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingVoiceScreen(
      router: OnboardingVoiceRouterImpl(),
    );
  }
}
