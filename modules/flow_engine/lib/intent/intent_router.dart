import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/social/meeting_flow_definition.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/intent/intent_result.dart';

sealed class VoiceOutcome {
  const VoiceOutcome();
}

class StartFresh extends VoiceOutcome {
  const StartFresh(this.definition);

  final FlowDefinition<FlowData> definition;
}

class StartPreseeded extends VoiceOutcome {
  const StartPreseeded({required this.definition, required this.data});

  final FlowDefinition<FlowData> definition;
  final FlowData data;
}

class RetryVoice extends VoiceOutcome {
  const RetryVoice();
}

class Unrecognized extends VoiceOutcome {
  const Unrecognized();
}

class IntentRouter {
  const IntentRouter();

  VoiceOutcome route(IntentResult intent) => switch (intent) {
        UnrecognizedIntent() => const RetryVoice(),
        SocialIntent i => StartPreseeded(
            definition: const MeetingFlowDefinition(),
            data: i.toFlowData(),
          ),
        FinanceIntent i => StartPreseeded(
            definition: const FinanceFlowDefinition(),
            data: i.toFlowData(),
          ),
        TaskIntent i => StartPreseeded(
            definition: const TaskFlowDefinition(),
            data: i.toFlowData(),
          ),
        RelaxIntent i => StartPreseeded(
            definition: const RelaxFlowDefinition(),
            data: i.toFlowData(),
          ),
      };

  VoiceOutcome routeCategory(String categoryId) => switch (categoryId) {
        'social' => const StartFresh(MeetingFlowDefinition()),
        'finance' => const StartFresh(FinanceFlowDefinition()),
        'tasks' => const StartFresh(TaskFlowDefinition()),
        'relax' => const StartFresh(RelaxFlowDefinition()),
        _ => const Unrecognized(),
      };
}
