import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/relaxation_summary_repository.dart';

/// Relaxation petal, read through the relaxation dashboard the leisure screen
/// already uses — so the two screens can't disagree about the same day.
///
/// The productive/leisure classification is not invented here. It is the rule
/// `TimesModel` documents and `LeisureScreen` applies: active relaxation counts
/// as productive time, passive and hobby count as leisure.
class RelaxationSummaryRepositoryImpl implements RelaxationSummaryRepository {
  const RelaxationSummaryRepositoryImpl({
    required GetRelaxationDashboardUseCase getDashboard,
  }) : _getDashboard = getDashboard;

  final GetRelaxationDashboardUseCase _getDashboard;

  @override
  Future<RelaxationSummary> getSummary(DateTime now) async {
    final result = await _getDashboard(RelaxationDashboardQueryModel(date: now));

    return result.fold(
      onFailure: (failure) => throw failure,
      onSuccess: (dashboard) {
        final today = dashboard.today;

        final productive = Duration(
          seconds: today.secondsOf(RelaxationKind.active),
        );
        final leisure = Duration(
          seconds: today.secondsOf(RelaxationKind.passive) +
              today.secondsOf(RelaxationKind.hobby),
        );

        final goal = dashboard.week.goalOf(RelaxationGoalKind.overall);

        return RelaxationSummary(
          productive: productive,
          leisure: leisure,
          sessionCountToday: today.sessionCount,
          goalMinutes: goal?.targetMinutes ?? 0,
          leftMinutes: goal == null
              ? 0
              : (goal.targetMinutes - goal.actualMinutes)
                  .clamp(0, goal.targetMinutes),
          // The backend doesn't cap progress at 100; the ring has nothing to
          // draw above it.
          weeklyPercent: goal?.progressPercentage.clamp(0, 100).toDouble(),
        );
      },
    );
  }
}
