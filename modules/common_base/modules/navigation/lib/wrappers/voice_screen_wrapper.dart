import 'package:ai_assistant/ai_assistant.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class VoiceScreenWrapper extends StatelessWidget {
  const VoiceScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return VoiceScreen(
      router: VoiceRouterImpl(),
    );
  }
}
