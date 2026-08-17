import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:network/network.dart';

/// Persists a completed finance goal to `POST /api/v1/finance/goals/`.
///
/// The flow only collects the goal title, target amount and target date; the
/// remaining API fields are fixed for now — `goal_type: saving` (the only type
/// today), `current_amount: 0.00` (a brand-new goal has nothing saved yet) and
/// `is_active: true`. Lives in the finance feature folder; wired via
/// `CategoryRegistry` in `flow_engine_bootstrap.dart`.
class FinanceGoalFlowSubmitter implements FlowSubmitter<FinanceData> {
  const FinanceGoalFlowSubmitter({required ApiService apiService}) : _apiService = apiService;

  final ApiService _apiService;

  @override
  Future<FinanceData> submit(FinanceData data) async {
    final goal = data.goal;
    final budget = data.budget;
    final targetDate = data.targetDate;
    if (goal == null || budget == null || targetDate == null) {
      // The engine guarantees goal + budget before the terminal state, and
      // `FinanceFlowDefinition.withDefaults` fills the date on every entry
      // path — hitting this means the flow was bypassed. Deliberately not
      // defaulted here: the confirm sheet renders this date, so quietly
      // substituting one would show the user a value and save another.
      throw StateError(
        'FinanceGoalFlowSubmitter received incomplete data: '
        'goal=$goal, budget=$budget, targetDate=$targetDate',
      );
    }

    final body = <String, dynamic>{
      'title': goal,
      'goal_type': 'saving',
      'target_amount': budget.toStringAsFixed(2),
      'current_amount': '0.00',
      'target_date': _yyyyMmDd(targetDate),
      'is_active': true,
    };

    await _apiService.post<Map<String, dynamic>>(
      Endpoints.financeGoals,
      body: body,
      parser: ObjectParser<Map<String, dynamic>>((json) => json),
    );

    return data;
  }

  static String _yyyyMmDd(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
