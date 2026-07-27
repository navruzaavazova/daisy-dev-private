import 'dart:convert';

import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart' show TimeOfDay;

import 'open_ai_service.dart';

/// Real per-step voice field extractor. Each method parses ONE field from a
/// spoken transcript via gpt-4o structured output, resolving relative dates and
/// times against the current clock.
///
/// Fail-safe by design: the [OpenAiSpeechService] is resolved lazily (its
/// factory throws when no API key is configured) and every call is wrapped so
/// that ANY failure — no key, network error, bad JSON — returns null. The flow
/// then simply keeps the user on the step to pick the value by hand; it never
/// falls back to a fabricated/guessed value.
class OpenAiGptExtractorService implements GptExtractorService {
  OpenAiGptExtractorService(this._serviceProvider,
      {this.model = 'gpt-4o-mini'});

  /// Lazy provider — deferred so a missing key doesn't crash app start, only
  /// no-ops the (optional) voice extraction.
  final OpenAiSpeechService Function() _serviceProvider;
  final String model;

  Future<Map<String, dynamic>?> _chat({
    required String system,
    required String transcript,
    required Map<String, dynamic> schema,
    required String schemaName,
  }) async {
    if (transcript.trim().isEmpty) return null;
    try {
      final raw = await _serviceProvider().chatJson(
        model: model,
        systemPrompt: system,
        userPrompt: transcript,
        jsonSchema: schema,
        schemaName: schemaName,
      );
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null; // Never a wrong/guessed value — the user picks instead.
    }
  }

  String get _today {
    final n = DateTime.now();
    return '${n.year.toString().padLeft(4, '0')}-'
        '${n.month.toString().padLeft(2, '0')}-'
        '${n.day.toString().padLeft(2, '0')}';
  }

  String get _clock {
    final n = DateTime.now();
    return '${n.hour.toString().padLeft(2, '0')}:'
        '${n.minute.toString().padLeft(2, '0')}';
  }

  static Map<String, dynamic> _oneField(
    String field,
    String type, {
    List<Object?>? enumValues,
  }) =>
      {
        'type': 'object',
        'properties': {
          field: {
            'type': [type, 'null'],
            if (enumValues != null) 'enum': enumValues,
          },
        },
        'required': [field],
        'additionalProperties': false,
      };

  @override
  Future<DateTime?> date(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_date',
      schema: _oneField('date', 'string'),
      system: '''
Extract the single calendar date the user stated, resolved to an absolute date.
CURRENT DATE: $_today
"today" -> CURRENT DATE; "tomorrow" -> +1 day; "next Monday"/"this Friday"/
"in 3 days"/"the 15th" -> resolve to an absolute "YYYY-MM-DD".
Return {"date": "YYYY-MM-DD"} or {"date": null} if none is stated or it cannot be
resolved. Never guess.''',
    );
    return _parseDate(json?['date'] as String?);
  }

  @override
  Future<TimeOfDay?> time(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_time',
      schema: _oneField('time', 'string'),
      system: '''
Extract the single clock time the user stated, in 24-hour "HH:MM".
CURRENT LOCAL TIME: $_clock
"6pm"->"18:00", "noon"->"12:00", "midnight"->"00:00", "morning"->"09:00",
"afternoon"->"14:00", "evening"->"19:00", "night"->"21:00".
Return {"time": "HH:MM"} or {"time": null} if none is stated. Never guess.''',
    );
    return _parseTime(json?['time'] as String?);
  }

  @override
  Future<TimeRange?> timeRange(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_time_range',
      schema: {
        'type': 'object',
        'properties': {
          'from': {
            'type': ['string', 'null']
          },
          'to': {
            'type': ['string', 'null']
          },
        },
        'required': ['from', 'to'],
        'additionalProperties': false,
      },
      system: '''
Extract a start and end time (24-hour "HH:MM") if the user stated a range.
"from 6 to 7pm" -> from "18:00", to "19:00". "3-5pm" -> from "15:00", to "17:00".
If only a single time is stated ("at 6pm"), set it as "from" and leave "to" null.
If none is stated, both null. Never guess a duration.''',
    );
    final from = _parseTime(json?['from'] as String?);
    final to = _parseTime(json?['to'] as String?);
    // Need both ends; a partial range lets the user finish it on the picker.
    if (from != null && to != null) return TimeRange(from: from, to: to);
    return null;
  }

  @override
  Future<double?> amount(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_amount',
      schema: _oneField('amount', 'number'),
      system: '''
Extract the single monetary amount the user stated as a plain number (no
currency symbol). "save 500 for vacation" -> 500. "a hundred bucks" -> 100.
Return {"amount": <number>} or {"amount": null} if none stated. Never guess.''',
    );
    return (json?['amount'] as num?)?.toDouble();
  }

  @override
  Future<String?> priority(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_priority',
      schema: _oneField('priority', 'string',
          enumValues: ['low', 'medium', 'high', null]),
      system: '''
Extract the task priority the user stated: "low", "medium", or "high".
"urgent"/"asap"/"important" -> "high"; "whenever"/"no rush" -> "low".
Return {"priority": "low|medium|high"} or {"priority": null} if not stated.''',
    );
    return json?['priority'] as String?;
  }

  @override
  Future<String?> location(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_location',
      schema: _oneField('location', 'string'),
      system: '''
Extract the place/location the user stated for the meet-up (a venue or address).
"at the coffee shop downtown" -> "coffee shop downtown".
Return {"location": "..."} or {"location": null} if none is stated.''',
    );
    return _trimOrNull(json?['location'] as String?);
  }

  @override
  Future<String?> subcategory(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_subcategory',
      schema: _oneField('subcategory', 'string',
          enumValues: ['family', 'friends', 'personal', null]),
      system: '''
Classify the relationship group referenced: "family" (partner, kids, parents,
siblings, relatives), "friends", or "personal" (romantic non-family).
Return {"subcategory": "family|friends|personal"} or {"subcategory": null}.''',
    );
    return json?['subcategory'] as String?;
  }

  @override
  Future<String?> contact(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_contact',
      schema: _oneField('contact', 'string'),
      system: '''
Extract the name of the person the user wants to meet, as spoken ("mom",
"Sarah", "my brother"). Return {"contact": "..."} or {"contact": null}.''',
    );
    return _trimOrNull(json?['contact'] as String?);
  }

  @override
  Future<String?> habitName(String t) async {
    final json = await _chat(
      transcript: t,
      schemaName: 'daisy_habit',
      schema: _oneField('habitName', 'string'),
      system: '''
Extract a short name for the wellbeing habit/activity described.
"do yoga at 6" -> "Yoga"; "meditate" -> "Meditation"; "go for a run" -> "Running".
1-2 words, capitalized. Return {"habitName": "..."} or {"habitName": null}.''',
    );
    return _trimOrNull(json?['habitName'] as String?);
  }

  static DateTime? _parseDate(String? s) {
    if (s == null || s.isEmpty) return null;
    try {
      final d = DateTime.parse(s);
      return DateTime(d.year, d.month, d.day);
    } catch (_) {
      return null;
    }
  }

  static TimeOfDay? _parseTime(String? s) {
    if (s == null || s.isEmpty) return null;
    final parts = s.split(':');
    if (parts.length < 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return null;
    }
    return TimeOfDay(hour: h, minute: m);
  }

  static String? _trimOrNull(String? s) {
    final v = s?.trim();
    return (v == null || v.isEmpty) ? null : v;
  }
}
