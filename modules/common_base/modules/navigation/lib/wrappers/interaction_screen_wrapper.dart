import 'package:ai_assistant/ai_assistant.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

// Один на все ветки: без состояния, только показывает пейвол.
const _limitRouter = AiLimitRouterImpl();

@RoutePage()
class InteractionScreenWrapper extends StatelessWidget {
  const InteractionScreenWrapper({this.categoryId, this.initialDate, super.key});

  // Optional: when present, the interaction screen opens directly into the
  // category's flow at step 1 (skipping the listening shell). When null the
  // screen opens in listening mode and resolves the category from the
  // user's first input. Each category needs its concrete `D` here so the
  // FlowBloc<D> covariance trap doesn't bite at the first event.
  final CategoryId? categoryId;

  // Optional date to seed the flow with (e.g. the day the user is viewing on
  // the work screen when they tap +). The task flow then defaults to that date
  // instead of asking again — the created task lands on the viewed day.
  final DateTime? initialDate;

  @override
  Widget build(BuildContext context) {
    final cat = categoryId;
    if (cat == null) {
      return const InteractionScreen<FlowData>(limitRouter: _limitRouter);
    }
    final seededDate = initialDate;
    return switch (cat) {
      CategoryId.tasks => InteractionScreen<TaskData>(
          limitRouter: _limitRouter,
          definition: const TaskFlowDefinition(),
          initialData: seededDate != null
              ? TaskData(
                  dueDate: DateTime(
                    seededDate.year,
                    seededDate.month,
                    seededDate.day,
                  ),
                )
              : null,
        ),
      CategoryId.social => InteractionScreen<MeetingData>(
          limitRouter: _limitRouter,
          definition: const MeetingFlowDefinition(),
          // Finishing a meet-up lands on the family dashboard rather than
          // popping back to wherever it was launched (home/voice) — so family
          // creation always ends in the family context. Work is intentionally
          // left on its default pop-back behaviour.
          onComplete: (context, _) => context.router.replace(const FamilyScreenRoute()),
        ),
      CategoryId.finance => const InteractionScreen<FinanceData>(
          limitRouter: _limitRouter,
          definition: FinanceFlowDefinition(),
        ),
      CategoryId.relax => const InteractionScreen<RelaxData>(
          limitRouter: _limitRouter,
          definition: RelaxFlowDefinition(),
        ),
    };
  }
}
