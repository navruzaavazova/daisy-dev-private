import 'package:common_base/endpoints.dart';
import 'package:finance/money/domain/models/goals_models/goal_model.dart';
import 'package:network/network.dart';

class FinanceGoalsRemoteDataSource {
  const FinanceGoalsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<GoalsPage> getGoals({
    String? goalType,
    bool? isActive,
    int page = 1,
    int pageSize = 50,
  }) {
    return _apiService.get<GoalsPage>(
      Endpoints.financeGoals,
      params: {
        if (goalType != null) 'goal_type': goalType,
        if (isActive != null) 'is_active': isActive,
        'page': page,
        'page_size': pageSize,
      },
      parser: ObjectParser(GoalsPage.fromResponseJson),
    );
  }

  /// Partial update (PATCH). Only the passed fields are sent; amounts go over
  /// the wire as strings, matching the create/read contract.
  Future<GoalModel> updateGoal(
    int id, {
    String? title,
    String? goalType,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    bool? isActive,
  }) {
    return _apiService.patch<GoalModel>(
      Endpoints.financeGoalById(id),
      body: {
        if (title != null) 'title': title,
        if (goalType != null) 'goal_type': goalType,
        if (targetAmount != null)
          'target_amount': targetAmount.toStringAsFixed(2),
        if (currentAmount != null)
          'current_amount': currentAmount.toStringAsFixed(2),
        if (targetDate != null) 'target_date': _yyyyMmDd(targetDate),
        if (isActive != null) 'is_active': isActive,
      },
      parser: ObjectParser(GoalModel.fromResponseJson),
    );
  }

  Future<void> deleteGoal(int id) {
    return _apiService.delete<void>(Endpoints.financeGoalById(id));
  }

  /// Adjusts the saved amount by a signed delta (PATCH `.../progress/`).
  Future<GoalModel> updateProgress(int id, double amountChange) {
    return _apiService.patch<GoalModel>(
      Endpoints.financeGoalProgress(id),
      body: {'amount_change': amountChange.toStringAsFixed(2)},
      parser: ObjectParser(GoalModel.fromResponseJson),
    );
  }

  static String _yyyyMmDd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
