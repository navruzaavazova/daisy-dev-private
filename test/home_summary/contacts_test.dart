import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/adapters/attendees.dart';
import 'package:main/home_summary/data/generator/home_summary_generator.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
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

SnapshotItem _contact() => SnapshotItem(
      category: SnapCategory.family,
      kind: SnapItemKind.contact,
      recordId: 77,
      title: 'Ivan',
      subtitle: 'Ivan Petrov',
      start: _now.add(const Duration(days: 1)),
      nav: NavTargetKind.personDetail,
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
  group('attendeesFrom', () {
    test('reads id plus any of the name shapes the backend uses', () {
      final attendees = attendeesFrom([
        {'id': 1, 'full_name': 'Ivan Petrov'},
        {'id': 2, 'name': 'Anna'},
        {'id': 3, 'display_name': 'Sophia Williams'},
        {'id': 4, 'first_name': 'Lev', 'last_name': 'Tolstoy'},
      ]);

      expect(attendees.map((a) => a.id), [1, 2, 3, 4]);
      expect(attendees.map((a) => a.fullName), [
        'Ivan Petrov',
        'Anna',
        'Sophia Williams',
        'Lev Tolstoy',
      ]);
    });

    test('skips entries we could not deep-link or name', () {
      final attendees = attendeesFrom([
        {'full_name': 'No Id Here'}, // unopenable
        {'id': 9}, // unnameable
        {'id': 10, 'full_name': '   '}, // blank
        'not a map',
        {'id': 11, 'full_name': 'Real Person'},
      ]);

      expect(attendees, hasLength(1));
      expect(attendees.single.id, 11);
    });

    test('null details yields nothing', () {
      expect(attendeesFrom(null), isEmpty);
    });
  });

  group('firstNameOf', () {
    test('keeps only the given name', () {
      expect(firstNameOf('Ivan Petrov'), 'Ivan');
      expect(firstNameOf('Sophia'), 'Sophia');
      expect(firstNameOf('  Lev   Tolstoy '), 'Lev');
    });
  });

  group('contacts and the model', () {
    test("a contact's surname never leaves the device", () async {
      final stub = _StubOpenAi({
        'greeting': 'Hi',
        'segments': [
          {'text': 'You are catching up with ', 'ref': null},
          {'text': 'Ivan', 'ref': 0},
          {'text': ' tomorrow.', 'ref': null},
        ],
      });

      await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot([_contact()]),
        firstName: 'Oleg',
        now: _now,
      );

      final payload = stub.capturedUserPrompt!;
      // The given name is needed for a warm sentence...
      expect(payload, contains('Ivan'));
      // ...the surname is not, and the contact never consented to it.
      expect(payload, isNot(contains('Petrov')));
      // Nor does the model ever see the person's record id.
      expect(payload, isNot(contains('77')));
    });

    test('the full name survives locally so the person route can open',
        () async {
      final stub = _StubOpenAi({
        'greeting': 'Hi',
        'segments': [
          {'text': 'Catch up with ', 'ref': null},
          {'text': 'Ivan', 'ref': 0},
          {'text': ' tomorrow.', 'ref': null},
        ],
      });

      final result = await HomeSummaryGenerator(service: stub).generate(
        snapshot: _snapshot([_contact()]),
        firstName: 'Oleg',
        now: _now,
      );

      final person = result!.segments.firstWhere((s) => s.isRecord);
      expect(person.nav, NavTargetKind.personDetail);
      expect(person.recordId, 77);
      expect(person.kind, SnapItemKind.contact);
      // PersonDetailScreenRoute requires a title as well as a personId.
      expect(person.subtitle, 'Ivan Petrov');
    });

    test('the sentence survives a cache round-trip', () {
      final original = HomeSummaryResult(
        greeting: 'Hi',
        segments: const [
          SummarySegment.text('Catch up with '),
          SummarySegment.item(
            text: 'Ivan',
            kind: SnapItemKind.contact,
            urgency: SnapUrgency.none,
            nav: NavTargetKind.personDetail,
            recordId: 77,
            subtitle: 'Ivan Petrov',
          ),
          SummarySegment.text(' tomorrow.'),
        ],
        sourceHash: 'abc',
        timeBucket: 'afternoon',
        generatedAt: _now,
      );

      final restored = HomeSummaryResult.fromJson(
        jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>,
      );

      expect(
        restored.segments.map((s) => s.text).join(),
        'Catch up with Ivan tomorrow.',
      );
      final person = restored.segments.firstWhere((s) => s.isRecord);
      expect(person.subtitle, 'Ivan Petrov');
      expect(person.nav, NavTargetKind.personDetail);
      expect(person.kind, SnapItemKind.contact);
      // Prose segments must not come back as fake records.
      expect(restored.segments.first.isRecord, isFalse);
    });

    test('a result cached by an older build never claims to be current', () {
      // The previous schema had `summary` + `highlights`; it decodes to zero
      // segments. It must not render blank, nor block regeneration.
      final stale = HomeSummaryResult.fromJson({
        'greeting': 'Hi',
        'summary': 'old shape',
        'highlights': <dynamic>[],
        'sourceHash': 'abc',
        'timeBucket': 'afternoon',
        'generatedAt': _now.toIso8601String(),
      });

      expect(stale.segments, isEmpty);
      expect(stale.matches('abc', 'afternoon'), isFalse);
    });
  });
}
