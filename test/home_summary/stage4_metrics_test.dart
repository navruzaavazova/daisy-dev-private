import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/generator/home_summary_generator.dart';
import 'package:main/home_summary/domain/category_mapping.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';

class _StubOpenAi extends OpenAiSpeechService {
  _StubOpenAi(this.response) : super(apiKey: 'test-key');

  final Map<String, dynamic> response;
  String? capturedUserPrompt;

  @override
  Future<String> chatJson({
    required String model,
    required String systemPrompt,
    required String userPrompt,
    required Map<String, dynamic> jsonSchema,
    required String schemaName,
  }) async {
    capturedUserPrompt = userPrompt;
    return jsonEncode(response);
  }
}

final _now = DateTime(2026, 7, 10, 12);

SnapshotItem _task(String title, {int id = 1}) => SnapshotItem(
      category: SnapCategory.work,
      kind: SnapItemKind.task,
      recordId: id,
      title: title,
      nav: NavTargetKind.workList,
      urgency: SnapUrgency.soon,
      end: _now.add(const Duration(hours: 2)),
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

void main() {
  group('categoryFrom', () {
    test('prefers the display name over the integer code', () {
      // Production ships {"category": 1, "category_display": "Work"}.
      expect(categoryFrom(code: 1, display: 'Work'), SnapCategory.work);
      // Code 1 is a copy-paste placeholder in the finance/leisure FABs, so a
      // display name must always win over it.
      expect(categoryFrom(code: 1, display: 'Leisure'), SnapCategory.leisure);
      expect(categoryFrom(code: 1, display: 'Finance'), SnapCategory.finance);
    });

    test('falls back to the codes we have evidence for', () {
      expect(categoryFrom(code: 2), SnapCategory.health);
      expect(categoryFrom(code: 3), SnapCategory.family);
      expect(categoryFrom(code: 4), SnapCategory.leisure);
    });

    test('matches display names the way the home stat cards do', () {
      expect(categoryFrom(display: 'Health & Sport'), SnapCategory.health);
      expect(categoryFrom(display: 'Relax'), SnapCategory.leisure);
      expect(categoryFrom(display: 'Social'), SnapCategory.family);
      expect(categoryFrom(display: 'money'), SnapCategory.finance);
    });

    test('defaults to work for unknown or absent input', () {
      expect(categoryFrom(), SnapCategory.work);
      expect(categoryFrom(code: null, display: null), SnapCategory.work);
      expect(categoryFrom(code: 99, display: 'Unrecognised'), SnapCategory.work);
    });
  });

  group('metrics are excluded from the content hash', () {
    test('a changing step count does not invalidate the cache', () {
      final task = _task('Ship it');

      final morning = contentHashOf([task, _metric('Steps', 1200, 'steps')]);
      final evening = contentHashOf([task, _metric('Steps', 9800, 'steps')]);

      // Steps tick up all day; regenerating for that would cost money and say
      // nothing new.
      expect(morning, evening);
    });

    test('but a changing task still does', () {
      final a = contentHashOf([_task('Ship it')]);
      final b = contentHashOf([_task('Ship it later')]);

      expect(a, isNot(b));
    });
  });

  group('snapshot partitions items', () {
    test('highlights exclude metrics; metrics exclude events', () {
      final snapshot = _snapshot([
        _task('Standup'),
        _metric('Steps', 8432, 'steps'),
        _metric('Calories', 412, 'kcal'),
      ]);

      expect(snapshot.highlights.map((i) => i.title), ['Standup']);
      expect(snapshot.metrics.map((i) => i.title), ['Steps', 'Calories']);
    });
  });

  group('health never reaches OpenAI', () {
    test('metrics are absent from the payload', () async {
      final stub = _StubOpenAi({
        'greeting': 'Hi',
        'summary': 'One task.',
        'highlights': [
          {'ref': 0, 'text': 'Standup', 'urgent': true},
        ],
      });

      await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot([
          _task('Standup'),
          _metric('Steps', 8432, 'steps'),
          _metric('Sleep', 7.5, 'h'),
        ]),
        firstName: 'Oleg',
        now: _now,
      );

      final payload = stub.capturedUserPrompt!;
      expect(payload, contains('Standup'));
      // HealthKit-derived values leaving the device is an App Store 5.1.3 risk.
      expect(payload, isNot(contains('Steps')));
      expect(payload, isNot(contains('8432')));
      expect(payload, isNot(contains('Sleep')));
      expect(payload, isNot(contains('7.5')));
    });

    test('refs index highlights, so a metric can never be referenced',
        () async {
      // If metrics were included, ref:1 would resolve to "Steps".
      final stub = _StubOpenAi({
        'greeting': 'Hi',
        'segments': [
          {'text': 'You have ', 'ref': null},
          {'text': 'Standup', 'ref': 0},
          {'text': ' and ', 'ref': null},
          {'text': 'your steps', 'ref': 1},
          {'text': '.', 'ref': null},
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot([_task('Standup'), _metric('Steps', 8432, 'steps')]),
        firstName: 'Oleg',
        now: _now,
      );

      // ref:1 is out of range for a 1-item highlight list, so that phrase
      // renders as plain words — a metric can never become a tappable record.
      final records = result!.segments.where((s) => s.isRecord).toList();
      expect(records, hasLength(1));
      expect(records.single.recordId, 1);
      expect(records.single.kind, SnapItemKind.task);
    });

    test('a metrics-only snapshot makes no API call at all', () async {
      final stub = _StubOpenAi(const {});

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot([_metric('Steps', 8432, 'steps')]),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNull);
      expect(stub.capturedUserPrompt, isNull);
    });
  });
}
