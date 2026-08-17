import 'package:flow_engine/flow_data.dart';

/// Payload submitted by the goal step. The goal screen captures both the goal
/// title and the (editable, default-today) target date via its chip, so it
/// submits them together — the definition unpacks both in `onStepCompleted`.
class FinanceGoalInput {
  const FinanceGoalInput({required this.goal, required this.targetDate});

  final String goal;
  final DateTime targetDate;
}

/// Collected state for the finance goal-creation flow. The flow gathers a
/// [goal] title and a target [budget]; [targetDate] defaults to today and is
/// edited via the chip on the goal step. The remaining API fields
/// (goal_type / current_amount / is_active) are constants applied by the
/// submitter, so they don't live here.
class FinanceData extends FlowData {
  const FinanceData({
    this.goal,
    this.budget,
    this.targetDate,
    this.source = InputSource.keyboard,
  });

  /// The saving goal title, e.g. "Need a gaming PC". Maps to `title`.
  final String? goal;

  /// Target amount for the goal. Maps to `target_amount`.
  final double? budget;

  /// The date the user wants to reach the goal by. Always present in practice:
  /// `FinanceFlowDefinition.withDefaults` fills it a month out when the caller
  /// supplies nothing, on both the keyboard and the voice path. Maps to
  /// `target_date`.
  final DateTime? targetDate;

  @override
  final InputSource source;

  FinanceData copyWith({
    String? goal,
    double? budget,
    DateTime? targetDate,
    InputSource? source,
  }) =>
      FinanceData(
        goal: goal ?? this.goal,
        budget: budget ?? this.budget,
        targetDate: targetDate ?? this.targetDate,
        source: source ?? this.source,
      );

  @override
  bool get isComplete => goal != null && budget != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (goal == null) 'finance.goal',
        if (budget == null) 'finance.budget',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'finance',
        'goal': goal,
        'budget': budget,
        'target_date': targetDate?.toIso8601String().split('T').first,
        'source': source.name,
      };
}
