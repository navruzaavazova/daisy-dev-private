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

class FinanceNotesStep extends FlowStep {
  const FinanceNotesStep() : super(id: 'finance.notes', isOptional: true);
}

class FinanceFlowDefinition extends FlowDefinition<FinanceData> {
  const FinanceFlowDefinition();

  @override
  CategoryId get categoryId => CategoryId.finance;

  @override
  List<FlowStep> get steps => const [
        GoalStep(),
        BudgetStep(),
        FinanceNotesStep(),
      ];

  @override
  FinanceData get initialData => const FinanceData();

  @override
  FinanceData onStepCompleted(
    FlowStep step,
    FinanceData current,
    Object payload,
  ) =>
      switch (step) {
        GoalStep() => current.copyWith(goal: payload as String),
        BudgetStep() => current.copyWith(budget: payload as double),
        FinanceNotesStep() => current.copyWith(notes: payload as String),
        _ => current,
      };

  @override
  FlowStep? nextStep(FlowStep current, FinanceData data) {
    if (data.missingRequiredStepIds.isNotEmpty) {
      final nextMissingId = data.missingRequiredStepIds.first;
      return steps.firstWhere((s) => s.id == nextMissingId);
    }
    final index = steps.indexOf(current);
    if (index < steps.length - 1) {
      final next = steps[index + 1];
      if (next.isOptional && canEnter(next, data)) return next;
    }
    return null;
  }

  @override
  bool canEnter(FlowStep step, FinanceData data) => switch (step) {
        GoalStep() => data.goal == null,
        BudgetStep() => data.budget == null,
        FinanceNotesStep() => true,
        _ => true,
      };

  @override
  FlowStep? recoveryFor(FlowStep failedStep, FinanceData data) =>
      switch (failedStep) {
        BudgetStep() => const GoalStep(),
        _ => const GoalStep(),
      };

  @override
  String? validate(FlowStep step, FinanceData current, Object payload) {
    return switch (step) {
      BudgetStep() when payload is double && payload <= 0 =>
        'Budget must be greater than zero',
      GoalStep() when payload is String && payload.trim().isEmpty =>
        'Please describe the goal',
      _ => null,
    };
  }

  @override
  StepConfig configFor(FlowStep step, FinanceData data) => switch (step) {
        GoalStep() => const StepConfig(
            question: 'What is the goal?',
            showBack: false,
          ),
        BudgetStep() => StepConfig(
            question: 'What is the budget?',
            hint: data.goal,
          ),
        FinanceNotesStep() => const StepConfig(
            question: 'Any notes to add?',
            ctaLabel: 'Add note',
            showSkip: true,
          ),
        _ => const StepConfig(question: ''),
      };
}
