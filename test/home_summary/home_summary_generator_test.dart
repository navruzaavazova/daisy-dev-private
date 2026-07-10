import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/generator/home_summary_generator.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';

/// Returns canned JSON instead of calling OpenAI. `OpenAiSpeechService` is a
/// plain class, so a subclass is all the seam we need — no mocking package.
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

final _now = DateTime(2026, 7, 7, 9); // 09:00 -> "morning"

SnapshotItem _item({
  required int id,
  required String title,
  required SnapUrgency urgency,
  DateTime? end,
}) =>
    SnapshotItem(
      category: SnapCategory.work,
      kind: SnapItemKind.event,
      recordId: id,
      title: title,
      nav: NavTargetKind.eventDetail,
      urgency: urgency,
      end: end,
    );

SummarySnapshot _snapshot(List<SnapshotItem> items) => SummarySnapshot(
      generatedAt: _now,
      windowStart: _now.subtract(const Duration(days: 7)),
      windowEnd: _now.add(const Duration(days: 14)),
      items: items,
      contentHash: contentHashOf(items),
    );

Map<String, dynamic> _seg(String text, [int? ref]) => {'text': text, 'ref': ref};

void main() {
  group('HomeSummaryGenerator', () {
    test('the record label is ours, never the model\'s paraphrase', () async {
      final items = [_item(id: 11, title: 'Standup', urgency: SnapUrgency.soon)];

      final stub = _StubOpenAi({
        'greeting': 'Morning',
        'segments': [
          _seg("You've got "),
          // The model paraphrases. We ignore it and insert the real title.
          _seg('that little morning sync thing', 0),
          _seg(' shortly.'),
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      final segments = result!.segments;
      expect(segments.map((s) => s.text).join(), "You've got Standup shortly.");
      expect(segments[0].isRecord, isFalse);
      expect(segments[1].isRecord, isTrue);
      expect(segments[1].text, 'Standup');
      expect(segments[1].recordId, 11);
      // Urgency comes from the item, never from the model.
      expect(segments[1].urgency, SnapUrgency.soon);
      expect(segments[2].isRecord, isFalse);
    });

    test('rejects a sentence that names the same record twice', () async {
      final items = [_item(id: 11, title: 'Standup', urgency: SnapUrgency.soon)];

      // Observed on device: the model tagged the connective "You've got" with a
      // ref, so the opener rendered bold with an icon. A repeated ref is the
      // signature of that mistake, and the sentence cannot be repaired.
      final stub = _StubOpenAi({
        'greeting': 'Morning',
        'segments': [
          _seg("You've got", 0),
          _seg(' '),
          _seg('the standup', 0),
          _seg(' shortly.'),
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNull);
    });

    test('rejects a sentence that opens with a record instead of prose',
        () async {
      final items = [_item(id: 11, title: 'Standup', urgency: SnapUrgency.none)];

      // Observed on device: the model dropped the opening words entirely, so
      // the summary began mid-air with a bold title.
      final stub = _StubOpenAi({
        'greeting': 'Morning',
        'segments': [_seg('Standup', 0), _seg(' is up shortly.')],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNull);
    });

    test('rejects two records jammed together with no connecting words',
        () async {
      final items = [
        _item(id: 1, title: 'Standup', urgency: SnapUrgency.none),
        _item(id: 2, title: 'Ship the docs', urgency: SnapUrgency.none),
      ];

      // This is a list wearing a sentence's clothes.
      final stub = _StubOpenAi({
        'greeting': 'Morning',
        'segments': [
          _seg('You have '),
          _seg('Standup', 0),
          _seg('Ship the docs', 1),
          _seg('.'),
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNull);
    });

    test('rejects a sentence that names no record at all', () async {
      final items = [_item(id: 11, title: 'Standup', urgency: SnapUrgency.none)];

      final stub = _StubOpenAi({
        'greeting': 'Morning',
        'segments': [_seg('You have a lovely day ahead.')],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      // Nothing tappable, nothing specific — the deterministic sentence is
      // strictly better.
      expect(result, isNull);
    });

    test('a hallucinated ref degrades to plain words, never a wrong link',
        () async {
      final items = [_item(id: 11, title: 'Standup', urgency: SnapUrgency.none)];

      final stub = _StubOpenAi({
        'greeting': 'Morning',
        'segments': [
          _seg('You have '),
          _seg('Standup', 0),
          _seg(' and '),
          _seg('a meeting that does not exist', 7),
          _seg(' and '),
          _seg('a negative one', -1),
          _seg('.'),
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      // The sentence still reads correctly, invented phrases and all...
      expect(
        result!.segments.map((s) => s.text).join(),
        'You have Standup and a meeting that does not exist and a negative one.',
      );
      // ...but only the real record is tappable, so nothing can mis-navigate.
      final records = result.segments.where((s) => s.isRecord).toList();
      expect(records, hasLength(1));
      expect(records.single.recordId, 11);
    });

    test('rejects the sentence when an overdue item is not named first',
        () async {
      final items = [
        _item(id: 1, title: 'Overdue thing', urgency: SnapUrgency.overdue),
        _item(id: 2, title: 'Later thing', urgency: SnapUrgency.upcoming),
      ];

      // The model buries the overdue item behind the pleasant one.
      final stub = _StubOpenAi({
        'greeting': 'Hey',
        'segments': [
          _seg('You have '),
          _seg('the later thing', 1),
          _seg(' and also '),
          _seg('the overdue thing', 0),
          _seg('.'),
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      // A sentence cannot be re-sorted, so it is discarded outright and the
      // caller falls back to the deterministic, urgent-first sentence.
      expect(result, isNull);
    });

    test('accepts the sentence when the overdue item leads', () async {
      final items = [
        _item(id: 1, title: 'Overdue thing', urgency: SnapUrgency.overdue),
        _item(id: 2, title: 'Later thing', urgency: SnapUrgency.upcoming),
      ];

      final stub = _StubOpenAi({
        'greeting': 'Hey',
        'segments': [
          _seg("You're overdue on "),
          _seg('the overdue thing', 0),
          _seg(', then there is '),
          _seg('the later thing', 1),
          _seg('.'),
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNotNull);
      final firstRecord = result!.segments.firstWhere((s) => s.isRecord);
      expect(firstRecord.recordId, 1);
      expect(firstRecord.urgency, SnapUrgency.overdue);
    });

    test('nothing overdue means no ordering constraint', () async {
      final items = [
        _item(id: 1, title: 'A', urgency: SnapUrgency.upcoming),
        _item(id: 2, title: 'B', urgency: SnapUrgency.none),
      ];

      final stub = _StubOpenAi({
        'greeting': 'Hey',
        'segments': [_seg('There is '), _seg('B', 1), _seg('.')],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNotNull);
    });

    test('never sends record ids or timestamps to the model', () async {
      final items = [
        _item(
          id: 999,
          title: 'Secret meeting',
          urgency: SnapUrgency.soon,
          end: _now.add(const Duration(hours: 2)),
        ),
      ];

      final stub = _StubOpenAi({
        'greeting': 'Hi',
        'segments': [_seg('You have '), _seg('the meeting', 0), _seg('.')],
      });

      await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(items),
        firstName: 'Oleg',
        now: _now,
      );

      final payload = stub.capturedUserPrompt!;
      expect(payload, contains('"ref":0'));
      expect(payload, contains('Secret meeting'));
      expect(payload, isNot(contains('999')));
      expect(payload, isNot(contains('2026-07-07')));
      expect(payload, contains('in 2h'));
    });

    test('returns null when there is nothing to summarise', () async {
      final stub = _StubOpenAi(const {});

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot(const []),
        firstName: 'Oleg',
        now: _now,
      );

      expect(result, isNull);
      expect(stub.capturedUserPrompt, isNull);
    });

    test('result only matches the snapshot it was generated from', () async {
      final items = [_item(id: 1, title: 'A', urgency: SnapUrgency.soon)];
      final snapshot = _snapshot(items);

      final stub = _StubOpenAi({
        'greeting': 'Hi',
        'segments': [_seg('You have '), _seg('A', 0), _seg('.')],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: snapshot,
        firstName: 'Oleg',
        now: _now,
      );

      expect(result!.matches(snapshot.contentHash, 'morning'), isTrue);
      expect(result.matches('different-hash', 'morning'), isFalse);
      expect(result.matches(snapshot.contentHash, 'evening'), isFalse);
    });
  });
}
