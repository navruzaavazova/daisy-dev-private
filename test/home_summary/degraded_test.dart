import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/projector/snapshot_projector.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';
import 'package:network/network.dart';

final _now = DateTime(2026, 7, 10, 14); // afternoon

SnapshotItem _task(String title) => SnapshotItem(
      category: SnapCategory.work,
      kind: SnapItemKind.task,
      recordId: 1,
      title: title,
      nav: NavTargetKind.workList,
      urgency: SnapUrgency.soon,
      end: _now.add(const Duration(hours: 2)),
    );

SnapshotItem _metric() => const SnapshotItem(
      category: SnapCategory.health,
      kind: SnapItemKind.metric,
      title: 'Steps',
      value: 8432,
      unit: 'steps',
      nav: NavTargetKind.healthDashboard,
      urgency: SnapUrgency.none,
    );

class _Working implements CategorySnapshotAdapter {
  const _Working(this.items);
  final List<SnapshotItem> items;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async => items;
}

class _Failing implements CategorySnapshotAdapter {
  const _Failing([this.failure = const ServerFailure(statusCode: 500)]);
  final Failure failure;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async =>
      throw failure;
}

class _RecordingCrashReporter implements CrashReporter {
  final reasons = <String>[];

  @override
  void recordNonFatal(Object error, StackTrace stackTrace, {String? reason}) {
    reasons.add(reason ?? '');
  }
}

SummarySnapshot _snapshot(List<SnapshotItem> items,
        {bool isDegraded = false}) =>
    SummarySnapshot(
      generatedAt: _now,
      windowStart: _now,
      windowEnd: _now,
      items: items,
      contentHash: contentHashOf(items),
      isDegraded: isDegraded,
    );

String _read(List<SummarySegment> segments) =>
    segments.map((s) => s.text).join();

void main() {
  group('the projector tells "failed" apart from "empty"', () {
    test('a failing source marks the snapshot degraded', () async {
      final snapshot =
          await const SnapshotProjector(adapters: [_Failing()]).project(_now);

      expect(snapshot.isDegraded, isTrue);
      expect(snapshot.items, isEmpty);
    });

    test('an empty-but-healthy source does NOT mark it degraded', () async {
      final snapshot =
          await const SnapshotProjector(adapters: [_Working([])]).project(_now);

      expect(snapshot.isDegraded, isFalse);
      expect(snapshot.items, isEmpty);
    });

    test('one source failing still yields the others', () async {
      final snapshot = await SnapshotProjector(
        adapters: [
          const _Failing(),
          _Working([_task('Ship it')])
        ],
      ).project(_now);

      expect(snapshot.isDegraded, isTrue);
      expect(snapshot.items.map((i) => i.title), ['Ship it']);
    });
  });

  group('a silent degradation is loud in the dashboard', () {
    test('a failing source is recorded as a non-fatal', () async {
      final reporter = _RecordingCrashReporter();

      await SnapshotProjector(
        adapters: const [_Failing()],
        crashReporter: reporter,
      ).project(_now);

      expect(reporter.reasons, hasLength(1));
      expect(reporter.reasons.single, contains('Home summary source failed'));
    });

    test('being offline is expected and is not reported', () async {
      final reporter = _RecordingCrashReporter();

      await SnapshotProjector(
        adapters: const [_Failing(NoConnectionFailure())],
        crashReporter: reporter,
      ).project(_now);

      // Otherwise every subway ride floods the dashboard.
      expect(reporter.reasons, isEmpty);
    });
  });

  group('the summary never claims a day is clear when it could not look', () {
    test('degraded with nothing to show says so, softly', () {
      final segments = sentenceFor(
        snapshot: _snapshot(const [], isDegraded: true),
        result: null,
        now: _now,
      );

      expect(_read(segments), daisyCannotSeeYourDay);
      // No red, no icon, no record: it is prose, not an error state.
      expect(segments.every((s) => !s.isRecord), isTrue);
    });

    test('genuinely empty says the day is clear', () {
      final segments = sentenceFor(
        snapshot: _snapshot(const []),
        result: null,
        now: _now,
      );

      expect(_read(segments),
          'Nothing needs you right now — enjoy your afternoon.');
    });

    test('degraded but partial shows what we have, silently', () {
      final segments = sentenceFor(
        snapshot: _snapshot([_task('Ship it')], isDegraded: true),
        result: null,
        now: _now,
      );

      // A partial summary still reads as true; it just says less.
      expect(_read(segments), contains('Ship it'));
      expect(_read(segments), isNot(contains(daisyCannotSeeYourDay)));
    });

    test('metrics alone do not disguise a failure as a clear day', () {
      // items is non-empty (a metric), but there is nothing to *say*.
      final segments = sentenceFor(
        snapshot: _snapshot([_metric()], isDegraded: true),
        result: null,
        now: _now,
      );

      expect(_read(segments), daisyCannotSeeYourDay);
    });

    test('no snapshot at all still says something', () {
      final segments = sentenceFor(snapshot: null, result: null, now: _now);

      // Previously this rendered a RichText with zero children — a blank line.
      expect(_read(segments), daisyCannotSeeYourDay);
    });
  });
}
