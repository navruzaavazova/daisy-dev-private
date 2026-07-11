import 'dart:async';

import 'package:actions/actions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/activity_rings_service.dart';
import 'package:main/home_summary/data/adapters/health_snapshot_adapter.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';

final _now = DateTime(2026, 7, 10, 14);

class _StubRepo implements StatisticsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _FakeHealthStats extends HealthStatsUseCase {
  _FakeHealthStats(this.stats) : super(repository: _StubRepo());

  final HealthStatsModel? stats;

  @override
  FutureOr<HealthStatsModel?> makeRequest(StatsQueryUseCaseParams params) =>
      stats;
}

class _FakeRings implements ActivityRingsService {
  _FakeRings(this.rings);
  final ActivityRings? rings;

  @override
  Future<ActivityRings?> today() async => rings;
}

class _ThrowingRings implements ActivityRingsService {
  @override
  Future<ActivityRings?> today() async => throw StateError('HealthKit blew up');
}

HealthStatsModel _stats() => const HealthStatsModel(
      totalSeconds: 1800, // 30 min
      avgAvgBpm: 72,
      totalSteps: 8432,
      totalKcal: 412,
    );

ActivityRings _rings({
  double moveKcal = 320,
  double moveGoalKcal = 500,
  double exerciseMinutes = 18,
  double exerciseGoalMinutes = 30,
  double standHours = 6,
  double standGoalHours = 12,
}) =>
    ActivityRings(
      moveKcal: moveKcal,
      moveGoalKcal: moveGoalKcal,
      exerciseMinutes: exerciseMinutes,
      exerciseGoalMinutes: exerciseGoalMinutes,
      standHours: standHours,
      standGoalHours: standGoalHours,
    );

Future<List<SnapshotItem>> _collect({ActivityRingsService? rings}) =>
    HealthSnapshotAdapter(
      getHealthStats: _FakeHealthStats(_stats()),
      activityRings: rings,
    ).collect(SnapshotWindow.around(_now));

SnapshotItem _named(List<SnapshotItem> items, String title) =>
    items.firstWhere((item) => item.title == title);

SummarySnapshot _snapshot(List<SnapshotItem> items) => SummarySnapshot(
      generatedAt: _now,
      windowStart: _now,
      windowEnd: _now,
      items: items,
      contentHash: contentHashOf(items),
    );

String _read(List<SummarySegment> segments) =>
    segments.map((segment) => segment.text).join();

void main() {
  group('goals come from the rings, or not at all', () {
    test('with rings, Move and Exercise carry the user\'s own goals', () async {
      final items = await _collect(rings: _FakeRings(_rings()));

      expect(_named(items, 'Move').target, 500);
      expect(_named(items, 'Exercise').target, 30);

      // Both sides of the comparison are HealthKit's, never mixed with the
      // backend's own kcal total.
      expect(_named(items, 'Move').value, 320);
    });

    test('steps never carry a goal, because Apple has none', () async {
      final items = await _collect(rings: _FakeRings(_rings()));

      expect(_named(items, 'Steps').target, isNull);
      expect(_named(items, 'Steps').hasGoal, isFalse);
    });

    test('without rings, the backend metrics are unchanged', () async {
      final items = await _collect();

      expect(items.map((i) => i.title), ['Steps', 'Calories', 'Active']);
      expect(items.every((item) => item.target == null), isTrue);
    });

    test('rings with no goals set fall back to backend metrics', () async {
      // A user who never opened Fitness: rings exist, every goal is zero.
      final rings = _FakeRings(
        _rings(moveGoalKcal: 0, exerciseGoalMinutes: 0, standGoalHours: 0),
      );
      final items = await _collect(rings: rings);

      expect(items.map((i) => i.title), ['Steps', 'Calories', 'Active']);
    });

    test('an untouched ring stays quiet rather than reading "0 of 500"',
        () async {
      final items = await _collect(rings: _FakeRings(_rings(moveKcal: 0)));

      expect(items.map((i) => i.title), isNot(contains('Move')));
    });
  });

  group('the rings are an enhancement, never a dependency', () {
    test('a HealthKit fault still yields the backend metrics', () async {
      final items = await _collect(rings: _ThrowingRings());

      // Not degraded, not empty — just un-compared.
      expect(items.map((i) => i.title), ['Steps', 'Calories', 'Active']);
    });

    test('no rings service at all is a normal configuration', () async {
      final items = await _collect(rings: _FakeRings(null));

      expect(items, isNotEmpty);
    });
  });

  group('a goal is encouragement, not a deadline', () {
    test('an unmet goal is never urgent', () async {
      final items = await _collect(rings: _FakeRings(_rings()));

      // Otherwise a step shortfall would outrank a genuinely overdue task.
      expect(items.every((item) => item.urgency == SnapUrgency.none), isTrue);
    });

    test('a shortfall is stated, never scolded', () {
      final items = [
        SnapshotItem(
          category: SnapCategory.health,
          kind: SnapItemKind.metric,
          title: 'Move',
          value: 320,
          target: 500,
          unit: 'kcal',
          nav: NavTargetKind.healthDashboard,
          urgency: SnapUrgency.none,
        ),
      ];

      expect(_read(healthSentence(_snapshot(items))),
          " You're at 320 of 500 kcal so far today.");
    });

    test('a met goal is celebrated by name, and stops repeating the target',
        () {
      final items = [
        SnapshotItem(
          category: SnapCategory.health,
          kind: SnapItemKind.metric,
          title: 'Move',
          value: 520,
          target: 500,
          unit: 'kcal',
          nav: NavTargetKind.healthDashboard,
          urgency: SnapUrgency.none,
        ),
      ];

      expect(
        _read(healthSentence(_snapshot(items))),
        " You're at 520 kcal so far today — that's your Move goal met.",
      );
    });
  });

  group('numbers read as writing, not as data', () {
    SnapshotItem metric(String title, num value, String unit, {num? target}) =>
        SnapshotItem(
          category: SnapCategory.health,
          kind: SnapItemKind.metric,
          title: title,
          value: value,
          unit: unit,
          target: target,
          nav: NavTargetKind.healthDashboard,
          urgency: SnapUrgency.none,
        );

    test('thousands are grouped', () {
      expect(segmentFor(metric('Steps', 8432, 'steps')).text, '8,432 steps');
      expect(segmentFor(metric('Steps', 12000, 'steps')).text, '12,000 steps');
      expect(segmentFor(metric('Steps', 942, 'steps')).text, '942 steps');
    });

    test('a fractional metric keeps its one decimal', () {
      expect(segmentFor(metric('Sleep', 7.5, 'h')).text, '7.5 h');
    });

    test('a goal is grouped too', () {
      expect(
        segmentFor(metric('Steps', 8432, 'steps', target: 10000)).text,
        '8,432 of 10,000 steps',
      );
    });
  });

  group('goals change nothing about privacy or cost', () {
    test('a goal does not enter the content hash', () {
      final without = contentHashOf([
        SnapshotItem(
          category: SnapCategory.health,
          kind: SnapItemKind.metric,
          title: 'Move',
          value: 320,
          target: 500,
          unit: 'kcal',
          nav: NavTargetKind.healthDashboard,
          urgency: SnapUrgency.none,
        ),
      ]);
      final with_ = contentHashOf([
        SnapshotItem(
          category: SnapCategory.health,
          kind: SnapItemKind.metric,
          title: 'Move',
          value: 480,
          target: 500,
          unit: 'kcal',
          nav: NavTargetKind.healthDashboard,
          urgency: SnapUrgency.none,
        ),
      ]);

      // Closing a ring over the afternoon must not trigger a paid regeneration.
      expect(without, with_);
    });

    test('a goal survives a cache round-trip', () {
      final item = SnapshotItem(
        category: SnapCategory.health,
        kind: SnapItemKind.metric,
        title: 'Move',
        value: 320,
        target: 500,
        unit: 'kcal',
        nav: NavTargetKind.healthDashboard,
        urgency: SnapUrgency.none,
      );

      expect(SnapshotItem.fromJson(item.toJson()).target, 500);
    });
  });
}
