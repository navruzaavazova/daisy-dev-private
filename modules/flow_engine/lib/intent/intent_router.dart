import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/features/social/meeting_flow_definition.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/intent/intent_result.dart';

sealed class VoiceOutcome {
  const VoiceOutcome();
}

// `startBloc` returns a FlowBloc whose D parameter is the concrete category
// data type (e.g. MeetingData) — the closure captures that knowledge — but is
// widened to FlowBloc<FlowData> for screens that hold blocs polymorphically.
// Avoids the FlowDefinition<MeetingData>-as-FlowDefinition<FlowData>
// contravariance trap that would otherwise crash on the first event.
class StartFresh extends VoiceOutcome {
  const StartFresh({required this.categoryId, required this.startBloc});

  final CategoryId categoryId;
  final FlowBloc<FlowData> Function() startBloc;
}

class StartPreseeded extends VoiceOutcome {
  const StartPreseeded({required this.categoryId, required this.startBloc});

  final CategoryId categoryId;
  final FlowBloc<FlowData> Function() startBloc;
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
            categoryId: CategoryId.social,
            startBloc: () {
              final b = FlowBloc<MeetingData>(
                definition: const MeetingFlowDefinition(),
              );
              b.startWithData(i.toFlowData());
              return b;
            },
          ),
        FinanceIntent i => StartPreseeded(
            categoryId: CategoryId.finance,
            startBloc: () {
              final b = FlowBloc<FinanceData>(
                definition: const FinanceFlowDefinition(),
              );
              b.startWithData(i.toFlowData());
              return b;
            },
          ),
        TaskIntent i => StartPreseeded(
            categoryId: CategoryId.tasks,
            startBloc: () {
              final b = FlowBloc<TaskData>(
                definition: const TaskFlowDefinition(),
              );
              b.startWithData(i.toFlowData());
              return b;
            },
          ),
        RelaxIntent i => StartPreseeded(
            categoryId: CategoryId.relax,
            startBloc: () {
              final b = FlowBloc<RelaxData>(
                definition: const RelaxFlowDefinition(),
              );
              b.startWithData(i.toFlowData());
              return b;
            },
          ),
      };

  // For callers that already know which category to start (e.g. a category
  // picker grid). Cannot land on `Unrecognized` — every CategoryId is valid.
  VoiceOutcome routeCategory(CategoryId categoryId) => switch (categoryId) {
        CategoryId.social => StartFresh(
            categoryId: CategoryId.social,
            startBloc: () {
              final b = FlowBloc<MeetingData>(
                definition: const MeetingFlowDefinition(),
              );
              b.start();
              return b;
            },
          ),
        CategoryId.finance => StartFresh(
            categoryId: CategoryId.finance,
            startBloc: () {
              final b = FlowBloc<FinanceData>(
                definition: const FinanceFlowDefinition(),
              );
              b.start();
              return b;
            },
          ),
        CategoryId.tasks => StartFresh(
            categoryId: CategoryId.tasks,
            startBloc: () {
              final b = FlowBloc<TaskData>(
                definition: const TaskFlowDefinition(),
              );
              b.start();
              return b;
            },
          ),
        CategoryId.relax => StartFresh(
            categoryId: CategoryId.relax,
            startBloc: () {
              final b = FlowBloc<RelaxData>(
                definition: const RelaxFlowDefinition(),
              );
              b.start();
              return b;
            },
          ),
      };
}
