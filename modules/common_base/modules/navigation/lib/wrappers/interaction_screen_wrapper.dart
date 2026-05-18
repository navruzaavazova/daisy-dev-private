import 'package:ai_assistant/ai_assistant.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';

@RoutePage()
class InteractionScreenWrapper extends StatelessWidget {
  const InteractionScreenWrapper({this.categoryId, super.key});

  // Optional: when present, the interaction screen opens directly into the
  // category's flow at step 1 (skipping the listening shell). When null the
  // screen opens in listening mode and resolves the category from the
  // user's first input. Each category needs its concrete `D` here so the
  // FlowBloc<D> covariance trap doesn't bite at the first event.
  final CategoryId? categoryId;

  @override
  Widget build(BuildContext context) {
    final cat = categoryId;
    if (cat == null) return const InteractionScreen<FlowData>();
    return switch (cat) {
      CategoryId.tasks => const InteractionScreen<TaskData>(
          definition: TaskFlowDefinition(),
        ),
      CategoryId.social => const InteractionScreen<MeetingData>(
          definition: MeetingFlowDefinition(),
        ),
      CategoryId.finance => const InteractionScreen<FinanceData>(
          definition: FinanceFlowDefinition(),
        ),
      CategoryId.relax => const InteractionScreen<RelaxData>(
          definition: RelaxFlowDefinition(),
        ),
    };
  }
}
