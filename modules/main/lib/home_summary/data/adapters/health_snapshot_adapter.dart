import 'package:actions/actions.dart';
import 'package:main/home_summary/data/activity_rings_service.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// Projects today's health metrics into the summary.
///
/// This is the adapter that justifies the whole [SnapshotItem] abstraction:
/// health is *not* event-shaped. It has no title, no deadline, no completion,
/// and no record to open — just scalars that drift all day. It collapses to
/// `kind: metric`, which the pipeline then treats differently in two places:
/// metrics are excluded from the content hash (steps tick up constantly and
/// would thrash the regeneration gate) and from the OpenAI payload.
///
/// Reads the **backend** stats endpoint via [HealthStatsUseCase], deliberately
/// not `HealthDashboardService`. The latter reads HealthKit/Health Connect
/// directly and will *request native permissions* if they aren't granted —
/// unacceptable on home load — and it is only registered inside the Health
/// route scope, so it isn't resolvable from here anyway.
///
/// On top of that it *optionally* reads Apple's Activity rings, which are the
/// only place a user-defined goal exists. Reading them cannot prompt (HealthKit
/// queries never present UI) and cannot fail the projection: no rings simply
/// means the metrics stay bare facts.
class HealthSnapshotAdapter implements CategorySnapshotAdapter {
  const HealthSnapshotAdapter({
    required HealthStatsUseCase getHealthStats,
    ActivityRingsService? activityRings,
  })  : _getHealthStats = getHealthStats,
        _activityRings = activityRings;

  final HealthStatsUseCase _getHealthStats;

  /// Null on Android, and in tests that don't care about goals.
  final ActivityRingsService? _activityRings;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async {
    // Metrics are a "today" concept, not a ±7 day window like events.
    final now = window.now;
    final startOfDay = DateTime(now.year, now.month, now.day);

    final rings = await _readRings();

    final result = await _getHealthStats(
      StatsQueryUseCaseParams(startTime: startOfDay, endTime: now),
    );

    return result.fold(
      // Propagate: the projector must be able to tell "nothing to show" apart
      // from "we could not look". Swallowing here made them identical.
      onFailure: (failure) => throw failure,
      onSuccess: (stats) =>
          stats == null ? const [] : _metricsOf(stats, rings: rings),
    );
  }

  /// The rings are an enhancement layered on top of the backend metrics, so a
  /// failure here must never degrade the snapshot — that flag is reserved for
  /// sources whose absence makes the summary untrue.
  Future<ActivityRings?> _readRings() async {
    try {
      return await _activityRings?.today();
    } catch (_) {
      return null;
    }
  }

  List<SnapshotItem> _metricsOf(
    HealthStatsModel stats, {
    required ActivityRings? rings,
  }) {
    final metrics = <SnapshotItem>[];

    void add(String title, num value, String unit, {num? target}) {
      // A zeroed metric is noise, not information. This also means an untouched
      // ring stays quiet at 6am rather than announcing "0 of 500 kcal".
      if (value <= 0) return;
      metrics.add(
        SnapshotItem(
          category: SnapCategory.health,
          kind: SnapItemKind.metric,
          title: title,
          value: value,
          unit: unit,
          // A goal of zero is Apple's "unset", not a target of nothing.
          target: target != null && target > 0 ? target : null,
          // No record to deep-link to; the dashboard is the only destination.
          nav: NavTargetKind.healthDashboard,
          // Never urgent, goal or not. See [SnapshotItem.target].
          urgency: SnapUrgency.none,
        ),
      );
    }

    // Steps first: it is the number people actually think in, and it is the one
    // metric Apple gives no goal for, so it always reads as a plain fact.
    add('Steps', stats.totalSteps.round(), 'steps');

    if (rings != null && rings.hasAnyGoal) {
      // Both sides of the comparison come from HealthKit. Pairing a HealthKit
      // goal with the backend's own kcal total would compare two different
      // measurements and could read as a goal missed when it wasn't.
      add(
        'Move',
        rings.moveKcal.round(),
        'kcal',
        target: rings.moveGoalKcal.round(),
      );
      add(
        'Exercise',
        rings.exerciseMinutes.round(),
        'min',
        target: rings.exerciseGoalMinutes.round(),
      );
    } else {
      add('Calories', stats.totalKcal.round(), 'kcal');
      add('Active', (stats.totalSeconds / 60).round(), 'min');
    }

    final sleepSeconds = stats.totalSleepSeconds;
    if (sleepSeconds != null) {
      add('Sleep', (sleepSeconds / 3600 * 10).round() / 10, 'h');
    }

    return metrics;
  }
}
