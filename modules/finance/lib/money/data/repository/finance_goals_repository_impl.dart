import 'package:finance/money/data/data_source/finance_goals_remote_data_source.dart';
import 'package:finance/money/domain/models/goals_models/goal_model.dart';
import 'package:finance/money/domain/repository/finance_goals_repository.dart';

class FinanceGoalsRepositoryImpl implements FinanceGoalsRepository {
  const FinanceGoalsRepositoryImpl({
    required FinanceGoalsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final FinanceGoalsRemoteDataSource _remoteDataSource;

  @override
  Future<GoalsPage> getGoals({
    String? goalType,
    bool? isActive,
    int page = 1,
    int pageSize = 50,
  }) =>
      _remoteDataSource.getGoals(
        goalType: goalType,
        isActive: isActive,
        page: page,
        pageSize: pageSize,
      );

  @override
  Future<GoalModel> updateGoal(
    int id, {
    String? title,
    String? goalType,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    bool? isActive,
  }) =>
      _remoteDataSource.updateGoal(
        id,
        title: title,
        goalType: goalType,
        targetAmount: targetAmount,
        currentAmount: currentAmount,
        targetDate: targetDate,
        isActive: isActive,
      );

  @override
  Future<void> deleteGoal(int id) => _remoteDataSource.deleteGoal(id);

  @override
  Future<GoalModel> updateProgress(int id, double amountChange) =>
      _remoteDataSource.updateProgress(id, amountChange);
}
