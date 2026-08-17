import 'package:actions/actions.dart';
import 'package:main/dashboard/data/data_source/health_day_steps_cache.dart';
import 'package:main/dashboard/data/data_source/health_source_connection.dart';
import 'package:main/dashboard/data/data_source/health_step_goal_storage.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/models/day_window.dart';
import 'package:main/dashboard/domain/repository/health_summary_repository.dart';

/// Health petal, read from the **backend** stats feed via [HealthStatsUseCase].
///
/// Deliberately not `HealthDashboardService`, which reads HealthKit / Health
/// Connect directly: that path *requests native permissions when called*, which
/// is unacceptable on the app's root screen, and it is only registered inside
/// the Health route scope so it isn't resolvable from here anyway. The same
/// reasoning is already written down in `HealthSnapshotAdapter`.
///
/// It also happens to be the better source: `HealthStatsModel` carries steps,
/// kcal, sleep *and* distance, where the native metrics object folds sleep into
/// a combined `relaxTime` and reports distance in miles.
class HealthSummaryRepositoryImpl implements HealthSummaryRepository {
  const HealthSummaryRepositoryImpl({
    required HealthStatsUseCase getHealthStats,
    required HealthStepGoalStorage stepGoal,
    required HealthSourceConnection connection,
    required HealthDayStepsCache dayCache,
  })  : _getHealthStats = getHealthStats,
        _stepGoal = stepGoal,
        _connection = connection,
        _dayCache = dayCache;

  final HealthStatsUseCase _getHealthStats;
  final HealthStepGoalStorage _stepGoal;
  final HealthSourceConnection _connection;
  final HealthDayStepsCache _dayCache;

  @override
  Future<HealthSummary> getSummary(DateTime now) async {
    // No source connected: there is nothing to read, and asking would cost the
    // whole seven-day sweep to learn what a local flag already knows. Returning
    // early is both the honest state and the cheapest path.
    if (!_connection.isConnected) {
      return const HealthSummary.denied(HealthSourceConnection.permissionName);
    }

    final goal = _stepGoal.read();
    final days = DashboardWindows.lastSevenDays(now);
    final today = days.last;
    final pastDays = days.take(days.length - 1);

    final cached = _dayCache.read();
    final fetchedPast = <String, double>{};

    // Past days come from the cache where possible. A day that has ended can
    // never change, so a hit here is as good as a request.
    final pastSteps = await Future.wait(
      pastDays.map((day) async {
        final key = HealthDayStepsCache.keyFor(day.start);
        final hit = cached[key];
        if (hit != null) return hit;

        final stats = await _statsFor(day.start, day.end);
        final steps = stats?.totalSteps;
        // Only persist what we actually read. A failed day stays uncached so
        // the next run retries it, rather than being remembered as zero.
        if (steps != null) fetchedPast[key] = steps;
        return steps;
      }),
    );

    // Today is always live: it is still accumulating, and caching a partial day
    // would freeze the ring at whatever the step count was when we first looked.
    final todayStats = await _statsFor(today.start, today.end);

    if (fetchedPast.isNotEmpty) {
      await _dayCache.write(fetchedPast, now);
    }

    final activeDays = [...pastSteps, todayStats?.totalSteps]
        .where((steps) => (steps ?? 0) >= goal)
        .length;

    return HealthSummary(
      steps: todayStats?.totalSteps,
      activeKcal: todayStats?.totalKcal,
      sleep: todayStats?.totalSleepSeconds == null
          ? null
          : Duration(seconds: todayStats!.totalSleepSeconds!),
      distanceMeters: todayStats?.totalMeters,
      activeDaysThisWeek: activeDays,
      stepGoal: goal,
      // A source is connected, so nothing is being withheld. An absent metric
      // here means "not recorded", which the em dash already says.
      missingPermission: null,
    );
  }

  Future<HealthStatsModel?> _statsFor(DateTime start, DateTime end) async {
    final result = await _getHealthStats(
      StatsQueryUseCaseParams(startTime: start, endTime: end),
    );
    return result.fold(
      // A single day failing must not cost the whole card: it drops out of the
      // active-day count rather than erroring the petal. Today's day is the
      // exception the user notices — its metrics come back null and render as
      // em dashes.
      onFailure: (_) => null,
      onSuccess: (stats) => stats,
    );
  }
}
