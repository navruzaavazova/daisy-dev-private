import 'package:common_base/common_base.dart';
import 'package:finance/money/domain/models/goals_models/goal_model.dart';

/// State for the finance dashboard's goals list + savings ring.
class FinanceGoalsState {
  const FinanceGoalsState({
    this.status = Statuses.initial,
    this.page,
    this.errorMessage,
  });

  final Statuses status;
  final GoalsPage? page;
  final String? errorMessage;

  List<GoalModel> get goals => page?.results ?? const [];

  bool get isLoading =>
      status == Statuses.initial || status == Statuses.loading;

  bool get hasError => status == Statuses.error;

  bool get isEmpty => status == Statuses.success && goals.isEmpty;

  double get totalSaved => page?.totalSaved ?? 0;

  double get overallFraction => page?.overallFraction ?? 0;
}
