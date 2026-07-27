import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';

/// Fake speech service: overrides [chatJson] so tests exercise the extractor's
/// parsing + fail-safe logic without any network call.
class _FakeSpeech extends OpenAiSpeechService {
  _FakeSpeech(this._respond) : super(apiKey: 'test');

  final Future<String> Function() _respond;

  @override
  Future<String> chatJson({
    required String model,
    required String systemPrompt,
    required String userPrompt,
    required Map<String, dynamic> jsonSchema,
    required String schemaName,
  }) =>
      _respond();
}

OpenAiGptExtractorService _returning(String json) =>
    OpenAiGptExtractorService(() => _FakeSpeech(() async => json));

void main() {
  test('parses an absolute date', () async {
    expect(await _returning('{"date":"2026-08-01"}').date('first of august'),
        DateTime(2026, 8, 1));
  });

  test('parses a time', () async {
    expect(await _returning('{"time":"18:30"}').time('half six'),
        const TimeOfDay(hour: 18, minute: 30));
  });

  test('parses a full time range', () async {
    final r =
        await _returning('{"from":"15:00","to":"17:00"}').timeRange('3 to 5pm');
    expect(r?.from, const TimeOfDay(hour: 15, minute: 0));
    expect(r?.to, const TimeOfDay(hour: 17, minute: 0));
  });

  test('a partial range (only a start) returns null so the user finishes it',
      () async {
    expect(await _returning('{"from":"15:00","to":null}').timeRange('at 3'),
        isNull);
  });

  test('parses an amount and a priority', () async {
    expect(
        await _returning('{"amount":500}').amount('save five hundred'), 500.0);
    expect(await _returning('{"priority":"high"}').priority('urgent'), 'high');
  });

  test('an unstated field comes back null (never guessed)', () async {
    expect(await _returning('{"date":null}').date('no date mentioned'), isNull);
  });

  test('fail-safe: ANY error (no key, network, bad JSON) returns null',
      () async {
    final boom = OpenAiGptExtractorService(
        () => _FakeSpeech(() async => throw Exception('no api key')));
    expect(await boom.date('tomorrow'), isNull);
    expect(await boom.time('6pm'), isNull);
    expect(await boom.amount('100'), isNull);

    final garbage = _returning('not json at all');
    expect(await garbage.date('tomorrow'), isNull);
  });
}
