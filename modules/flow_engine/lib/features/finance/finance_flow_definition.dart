import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';

class GoalStep extends FlowStep {
  const GoalStep() : super(id: 'finance.goal');
}

class BudgetStep extends FlowStep {
  const BudgetStep() : super(id: 'finance.budget');
}

/// Finance goal-creation flow: name the saving goal (with a target date picked
/// via the chip) → enter the target budget → confirm → POST. Mirrors the task
/// flow's structure; the date is captured on the goal step rather than as its
/// own step, so there are only two collect steps.
class FinanceFlowDefinition extends FlowDefinition<FinanceData> {
  const FinanceFlowDefinition();

  @override
  CategoryId get categoryId => CategoryId.finance;

  @override
  List<FlowStep> get steps => const [
        GoalStep(),
        BudgetStep(),
      ];

  /// Target date defaults to today (editable via the goal step's chip), so it
  /// is always present. Not const — it reads the current day.
  @override
  FinanceData get initialData {
    final now = DateTime.now();
    return FinanceData(targetDate: DateTime(now.year, now.month, now.day));
  }

  @override
  FinanceData onStepCompleted(
    FlowStep step,
    FinanceData current,
    Object payload,
  ) =>
      switch (step) {
        GoalStep() when payload is FinanceGoalInput => current.copyWith(
            goal: payload.goal,
            targetDate: payload.targetDate,
          ),
        // Tolerate a bare string (e.g. voice extraction) — keep the existing
        // date.
        GoalStep() => current.copyWith(goal: payload as String),
        BudgetStep() => current.copyWith(budget: payload as double),
        _ => current,
      };

  @override
  FlowStep? nextStep(FlowStep current, FinanceData data) {
    if (data.missingRequiredStepIds.isNotEmpty) {
      final nextMissingId = data.missingRequiredStepIds.first;
      return steps.firstWhere((s) => s.id == nextMissingId);
    }
    return null;
  }

  @override
  bool canEnter(FlowStep step, FinanceData data) => switch (step) {
        GoalStep() => data.goal == null,
        BudgetStep() => data.budget == null,
        _ => true,
      };

  @override
  FlowStep? recoveryFor(FlowStep failedStep, FinanceData data) =>
      const GoalStep();

  @override
  String? validate(FlowStep step, FinanceData current, Object payload) {
    return switch (step) {
      BudgetStep() when payload is double && payload <= 0 =>
        'Budget must be greater than zero',
      GoalStep() when payload is FinanceGoalInput && payload.goal.trim().isEmpty =>
        'Please describe the goal',
      GoalStep() when payload is String && payload.trim().isEmpty =>
        'Please describe the goal',
      _ => null,
    };
  }

  @override
  StepConfig configFor(FlowStep step, FinanceData data) => switch (step) {
        GoalStep() => const StepConfig(
            question: "What's the saving goal you want daisy to fulfil?",
            ctaLabel: 'Continue',
            showBack: false,
          ),
        BudgetStep() => const StepConfig(
            question: 'Estimated Budget?',
            ctaLabel: 'Continue',
          ),
        _ => const StepConfig(question: ''),
      };
}
