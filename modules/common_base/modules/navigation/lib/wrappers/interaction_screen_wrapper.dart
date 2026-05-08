import 'package:ai_assistant/ai_assistant.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';

@RoutePage()
class InteractionScreenWrapper extends StatelessWidget {
  const InteractionScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return const InteractionScreen<FlowData>();
  }
}
