import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';

final _now = DateTime(2026, 7, 10, 14); // afternoon

SnapshotItem _task(String title, {required Duration due, int id = 1}) =>
    SnapshotItem(
      category: SnapCategory.work,
      kind: SnapItemKind.task,
      recordId: id,
      title: title,
      nav: NavTargetKind.workList,
      urgency: computeUrgency(now: _now, end: _now.add(due)),
      end: _now.add(due),
    );

SnapshotItem _metric(String title, num value, String unit) => SnapshotItem(
      category: SnapCategory.health,
      kind: SnapItemKind.metric,
      title: title,
      value: value,
      unit: unit,
      nav: NavTargetKind.healthDashboard,
      urgency: SnapUrgency.none,
    );

SummarySnapshot _snapshot(List<SnapshotItem> items) => SummarySnapshot(
      generatedAt: _now,
      windowStart: _now,
      windowEnd: _now,
      items: items,
      contentHash: contentHashOf(items),
    );

String _read(List<SummarySegment> segments) =>
    segments.map((s) => s.text).join();

void main() {
  group('deterministicSentence', () {
    test('reads as a sentence and names records inline', () {
      final segments = deterministicSentence(
        _snapshot([
          _task('Fix the bug', due: const Duration(hours: 3), id: 1),
          _task('Write the doc', due: const Duration(days: 1), id: 2),
        ]),
        _now,
      );

      expect(
        _read(segments),
        "You've got Fix the bug in 3h, and then Write the doc tomorrow.",
      );

      final records = segments.where((s) => s.isRecord).toList();
      expect(records.map((s) => s.recordId), [1, 2]);
      expect(records.first.urgency, SnapUrgency.soon);
      expect(records.first.nav, NavTargetKind.workList);
    });

    test('an empty plate reads warmly, with no records', () {
      final segments = deterministicSentence(_snapshot(const []), _now);

      // Daisy's voice must survive the model being unavailable.
      expect(
        _read(segments),
        'Nothing needs you right now — enjoy your afternoon.',
      );
      expect(segments.every((s) => !s.isRecord), isTrue);
    });

    test('it names at most two records', () {
      final segments = deterministicSentence(
        _snapshot([
          _task('One', due: const Duration(hours: 1), id: 1),
          _task('Two', due: const Duration(hours: 2), id: 2),
          _task('Three', due: const Duration(hours: 3), id: 3),
        ]),
        _now,
      );

      expect(segments.where((s) => s.isRecord), hasLength(2));
    });
  });

  group('healthSentence', () {
    test('renders metrics as their value, tappable to the dashboard', () {
      final segments = healthSentence(
        _snapshot([
          _metric('Steps', 8432, 'steps'),
          _metric('Calories', 412, 'kcal')
        ]),
      );

      expect(
        _read(segments),
        " You're at 8,432 steps and 412 kcal so far today.",
      );

      final records = segments.where((s) => s.isRecord).toList();
      expect(records, hasLength(2));
      expect(records.first.nav, NavTargetKind.healthDashboard);
      expect(records.first.kind, SnapItemKind.metric);
      // A metric has no record, so it can never deep-link to one.
      expect(records.first.recordId, isNull);
    });

    test('no metrics means no clause at all', () {
      expect(healthSentence(_snapshot(const [])), isEmpty);
      // Zero-valued metrics are filtered upstream by the adapter, but an
      // event-only snapshot must also yield nothing here.
      expect(
        healthSentence(_snapshot([_task('x', due: const Duration(hours: 1))])),
        isEmpty,
      );
    });

    test('a whole-number double does not render as 8432.0', () {
      final segments =
          healthSentence(_snapshot([_metric('Steps', 8432.0, 'steps')]));

      expect(_read(segments), contains('8,432 steps'));
      expect(_read(segments), isNot(contains('8432.0')));
    });
  });
}
