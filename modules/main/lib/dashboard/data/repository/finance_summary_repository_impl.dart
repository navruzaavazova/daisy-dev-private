import 'package:finance/money/domain/repository/finance_goals_repository.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/finance_summary_repository.dart';

/// Finance petal. **No behavioural change** — the numbers, the rounding and the
/// clamping are the ones that were already on screen.
///
/// What changes is where they come from. This used to be a raw `ApiService.get`
/// on `Endpoints.financeGoals` inside a presentation-layer `ChangeNotifier`,
/// hand-parsing `Map<String, dynamic>` with its failures swallowed by a bare
/// `catch`. The finance module has had a real repository the whole time; the
/// dashboard simply never used it. Now it does, and Finance produces the same
/// shape as the other four petals.
class FinanceSummaryRepositoryImpl implements FinanceSummaryRepository {
  const FinanceSummaryRepositoryImpl({
    required FinanceGoalsRepository repository,
  }) : _repository = repository;

  final FinanceGoalsRepository _repository;

  static const int _pageSize = 50;

  @override
  Future<FinanceSummary> getSummary(DateTime now) async {
    final page = await _repository.getGoals(
      isActive: true,
      page: 1,
      pageSize: _pageSize,
    );

    final saved = page.totalSaved;
    final target = page.totalTarget;

    return FinanceSummary(
      goalCount: page.results.length,
      percent: target > 0 ? ((saved / target) * 100).clamp(0, 100).toDouble() : 0,
      left: (target - saved).clamp(0, double.infinity).toDouble(),
    );
  }
}
