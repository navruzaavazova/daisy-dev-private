import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class NameFieldRouterImpl implements NameFieldRouter {
  @override
  void navigateToVoice(BuildContext context) => context.router.push(
        VoiceScreenRoute(),
      );
}
