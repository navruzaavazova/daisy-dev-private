import 'package:common_base/common_base.dart';
import 'package:finance/money/domain/repository/finance_goals_repository.dart';
import 'package:finance/money/presentation/bloc/finance_goals_state.dart';

/// Loads the user's financial goals for the dashboard. A Cubit (single fetch,
/// no per-item events) matching the codebase's other read-only screen cubits.
class FinanceGoalsCubit extends Cubit<FinanceGoalsState> {
  FinanceGoalsCubit({required FinanceGoalsRepository repository})
      : _repository = repository,
        super(const FinanceGoalsState());

  final FinanceGoalsRepository _repository;

  Future<void> load() async {
    emit(const FinanceGoalsState(status: Statuses.loading));
    try {
      final page = await _repository.getGoals(page: 1, pageSize: 50);
      emit(FinanceGoalsState(status: Statuses.success, page: page));
    } catch (e) {
      emit(FinanceGoalsState(status: Statuses.error, errorMessage: e.toString()));
    }
  }

  /// Re-fetches the list without flashing the full-screen loader — used after a
  /// goal mutation so the dashboard reflects the change in place.
  Future<void> _refreshSilently() async {
    try {
      final page = await _repository.getGoals(page: 1, pageSize: 50);
      emit(FinanceGoalsState(status: Statuses.success, page: page));
    } catch (_) {
      // Keep the current list on a refresh miss; the mutation itself already
      // succeeded, so blanking the screen would be worse than a stale count.
    }
  }

  /// Adjusts a goal's saved amount by [delta] (`PATCH .../progress/`), then
  /// refreshes. Returns false so the caller can surface a failure.
  Future<bool> adjustProgress(int id, double delta) =>
      _mutate(() => _repository.updateProgress(id, delta));

  /// Edits a goal's editable fields (`PATCH .../{id}/`), then refreshes.
  Future<bool> editGoal(
    int id, {
    String? title,
    double? targetAmount,
    DateTime? targetDate,
  }) =>
      _mutate(() => _repository.updateGoal(
            id,
            title: title,
            targetAmount: targetAmount,
            targetDate: targetDate,
          ));

  /// Deletes a goal (`DELETE .../{id}/`), then refreshes.
  Future<bool> deleteGoal(int id) =>
      _mutate(() => _repository.deleteGoal(id));

  Future<bool> _mutate(Future<void> Function() action) async {
    try {
      await action();
      await _refreshSilently();
      return true;
    } catch (_) {
      return false;
    }
  }
}
