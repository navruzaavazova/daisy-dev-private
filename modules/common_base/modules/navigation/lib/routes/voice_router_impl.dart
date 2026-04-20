import 'package:ai_assistant/ai_assistant.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class VoiceRouterImpl implements VoiceRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
