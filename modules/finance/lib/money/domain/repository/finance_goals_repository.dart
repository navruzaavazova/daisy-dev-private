import 'package:finance/money/domain/models/goals_models/goal_model.dart';

/// Access to the user's financial goals (`/api/v1/finance/goals/`).
abstract interface class FinanceGoalsRepository {
  Future<GoalsPage> getGoals({
    String? goalType,
    bool? isActive,
    int page,
    int pageSize,
  });

  /// Partial update of a single goal (title / target / date / active flag).
  Future<GoalModel> updateGoal(
    int id, {
    String? title,
    String? goalType,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    bool? isActive,
  });

  Future<void> deleteGoal(int id);

  /// Adjusts the saved amount by a signed delta.
  Future<GoalModel> updateProgress(int id, double amountChange);
}
