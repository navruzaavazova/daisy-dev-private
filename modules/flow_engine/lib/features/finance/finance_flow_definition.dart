import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;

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

  /// Target date is always present, defaulted here and editable via the goal
  /// step's chip. Not const — it reads the current day.
  @override
  FinanceData get initialData => withDefaults(const FinanceData());

  /// The target date is required by the submitter but is **not** a step — it
  /// rides along on the goal step's date chip. So a flow that skips the goal
  /// step never sets it, which is exactly what happens when voice extraction
  /// preseeds the goal: the confirm sheet showed "Not set" and the submitter
  /// then threw `StateError`.
  ///
  /// Defined here rather than only in [initialData] so both entry points —
  /// `start()` and `startWithData()`/`seedData()` — get the same default.
  ///
  /// One month out, not today. "Save $11,000 by today" is never what anyone
  /// means, and the value is not hidden: the confirm sheet shows the date and
  /// routes edits back to the goal step, so an assumption the user can see and
  /// correct beats an extra step on the say-it-all-at-once path.
  @override
  FinanceData withDefaults(FinanceData preseeded) {
    if (preseeded.targetDate != null) return preseeded;
    return preseeded.copyWith(targetDate: oneMonthFrom(DateTime.now()));
  }

  /// Same day next month, clamped to that month's length.
  ///
  /// `DateTime(y, m + 1, 31)` silently rolls over — 31 January would land on
  /// 3 March rather than reading as "a month later". Clamping keeps it at
  /// 28 February.
  ///
  /// Exposed so the edge cases can be tested against fixed dates instead of
  /// against a copy of this arithmetic, which would agree with a bug in it.
  @visibleForTesting
  static DateTime oneMonthFrom(DateTime now) {
    final year = now.month == 12 ? now.year + 1 : now.year;
    final month = now.month == 12 ? 1 : now.month + 1;
    // Day 0 of the following month is the last day of `month`.
    final lastDayOfMonth = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, now.day.clamp(1, lastDayOfMonth));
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
  FlowStep? recoveryFor(FlowStep failedStep, FinanceData data) => const GoalStep();

  @override
  String? validate(FlowStep step, FinanceData current, Object payload) {
    return switch (step) {
      BudgetStep() when payload is double && payload <= 0 => 'Budget must be greater than zero',
      GoalStep() when payload is FinanceGoalInput && payload.goal.trim().isEmpty => 'Please describe the goal',
      GoalStep() when payload is String && payload.trim().isEmpty => 'Please describe the goal',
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
