import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/dashboard/data/data_source/health_day_steps_cache.dart';
import 'package:main/dashboard/data/data_source/health_source_connection.dart';
import 'package:main/dashboard/data/data_source/health_step_goal_storage.dart';
import 'package:main/dashboard/data/repository/health_summary_repository_impl.dart';

import 'memory_local_storage.dart';

final _now = DateTime(2026, 8, 13, 15);

/// Records which day windows were asked for, so request count is assertable.
///
/// A day with no entry resolves to `null` — the repository treats a missing
/// reading and a failed one identically (neither is cached, neither counts
/// toward the ring), so null covers both paths.
class _FakeStatsRepo implements StatisticsRepository {
  _FakeStatsRepo(this.stepsByDay);

  final Map<String, double> stepsByDay;
  final List<String> requested = [];

  @override
  Future<HealthStatsModel?> getHealthStats({
    required StatsQueryUseCaseParams params,
  }) async {
    final key = HealthDayStepsCache.keyFor(params.startTime!);
    requested.add(key);
    final steps = stepsByDay[key];
    if (steps == null) return null;
    return HealthStatsModel(
      totalSeconds: 3600,
      avgAvgBpm: 70,
      totalSteps: steps,
      totalKcal: 480,
      totalSleepSeconds: 26400,
      totalMeters: 5200,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late MemoryLocalStorage storage;
  late _FakeStatsRepo repo;

  /// Seven days ending 13 Aug, all comfortably over the 7,000 default.
  Map<String, double> sevenGoodDays() => {
        for (var day = 7; day <= 13; day++)
          '2026-08-${day.toString().padLeft(2, '0')}': 9000,
      };

  HealthSummaryRepositoryImpl build() => HealthSummaryRepositoryImpl(
        getHealthStats: HealthStatsUseCase(repository: repo),
        stepGoal: HealthStepGoalStorage(localStorage: storage),
        connection: HealthSourceConnection(localStorage: storage),
        dayCache: HealthDayStepsCache(localStorage: storage),
      );

  void connectSource() =>
      storage.values[LocalStorageKey.isAppleHealthSync] = true;

  setUp(() {
    storage = MemoryLocalStorage();
    repo = _FakeStatsRepo(sevenGoodDays());
  });

  group('no health source connected', () {
    test('returns denied without making a single request', () async {
      final summary = await build().getSummary(_now);

      expect(summary.missingPermission, 'health');
      // The whole point: a local flag already answers this, so paying seven
      // requests to rediscover it is pure waste.
      expect(repo.requested, isEmpty);
    });

    test('a Google Fit connection also counts as connected', () async {
      storage.values[LocalStorageKey.isGoogleFitSync] = true;
      final summary = await build().getSummary(_now);

      expect(summary.missingPermission, isNull);
      expect(repo.requested, isNotEmpty);
    });
  });

  group('first run', () {
    test('sweeps all seven days', () async {
      connectSource();
      final summary = await build().getSummary(_now);

      expect(repo.requested, hasLength(7));
      expect(summary.activeDaysThisWeek, 7);
      expect(summary.stepGoal, 7000);
    });

    test('today is read live and never cached', () async {
      connectSource();
      await build().getSummary(_now);

      final cached = HealthDayStepsCache(localStorage: storage).read();
      // Six past days persisted; today deliberately absent — it is still
      // accumulating, and freezing a 3pm reading would lie for the rest of
      // the day and forever after.
      expect(cached.keys, hasLength(6));
      expect(cached.containsKey('2026-08-13'), isFalse);
      expect(cached.containsKey('2026-08-12'), isTrue);
    });
  });

  group('subsequent runs', () {
    test('only today and the newly-finished day are requested', () async {
      connectSource();
      await build().getSummary(_now);

      // Next day. Days 08..12 are cached; 13 has just become a past day and was
      // never cached, and 14 is the new today.
      repo
        ..requested.clear()
        ..stepsByDay['2026-08-14'] = 9000;

      await build().getSummary(DateTime(2026, 8, 14, 9));

      expect(repo.requested, ['2026-08-13', '2026-08-14']);
    });

    test('a repeat on the same day only re-reads today', () async {
      connectSource();
      await build().getSummary(_now);
      repo.requested.clear();

      await build().getSummary(DateTime(2026, 8, 13, 20));

      expect(repo.requested, ['2026-08-13']);
    });
  });

  group('the ring', () {
    test('counts only days meeting the goal', () async {
      connectSource();
      repo = _FakeStatsRepo({
        '2026-08-07': 9000,
        '2026-08-08': 3000,
        '2026-08-09': 12000,
        '2026-08-10': 500,
        '2026-08-11': 7000, // exactly the goal counts
        '2026-08-12': 6999, // one short does not
        '2026-08-13': 8000,
      });

      final summary = await build().getSummary(_now);

      expect(summary.activeDaysThisWeek, 4);
      expect(summary.weeklyPercent, closeTo(57.1, 0.1));
    });

    test('respects a stored goal over the default', () async {
      connectSource();
      await HealthStepGoalStorage(localStorage: storage).write(10000);

      final summary = await build().getSummary(_now);

      expect(summary.stepGoal, 10000);
      // Every day was 9,000 — under the raised bar.
      expect(summary.activeDaysThisWeek, 0);
    });

    test('a day with no reading is not cached, so it retries next time',
        () async {
      connectSource();
      repo = _FakeStatsRepo(sevenGoodDays()..remove('2026-08-10'));

      await build().getSummary(_now);
      expect(
          HealthDayStepsCache(localStorage: storage).read().keys, hasLength(5));

      repo
        ..requested.clear()
        ..stepsByDay['2026-08-10'] = 9000;

      await build().getSummary(_now);
      // The missing day is asked for again rather than remembered as zero.
      expect(repo.requested, contains('2026-08-10'));
    });
  });

  group("today's metrics", () {
    test('come from the live read, not the cache', () async {
      connectSource();
      final summary = await build().getSummary(_now);

      expect(summary.steps, 9000);
      expect(summary.activeKcal, 480);
      expect(summary.sleep, const Duration(seconds: 26400));
      expect(summary.distanceMeters, 5200);
    });

    test('are null when today has no reading, without erroring the petal',
        () async {
      connectSource();
      repo = _FakeStatsRepo(sevenGoodDays()..remove('2026-08-13'));

      final summary = await build().getSummary(_now);

      expect(summary.steps, isNull);
      expect(summary.missingPermission, isNull);
      // Six past days still qualified.
      expect(summary.activeDaysThisWeek, 6);
    });
  });
}
