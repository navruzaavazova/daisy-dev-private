import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:network/network.dart';

/// Per-step voice field extractor backed by the AI **bridge** (`/ai/complete`)
/// instead of client-side OpenAI. Drop-in replacement for
/// `OpenAiGptExtractorService`: same `GptExtractorService` interface and the
/// same output parsing — but the prompts + schemas now live on the backend, so
/// each call only names a `daisy_*` operation and passes the transcript
/// (+ device-local date/time where the extractor needs it).
///
/// Fail-safe by design: any failure — network error, bad JSON, empty input —
/// returns null, so the flow keeps the user on the step to pick the value by
/// hand. Never a fabricated/guessed value. See docs/ai-backend-migration-guide.md
/// (seam 3).
class BackendGptExtractorService implements GptExtractorService {
  const BackendGptExtractorService(this._bridge);

  final AiBridgeService _bridge;

  /// Calls [operation] on the bridge with the transcript, decodes the returned
  /// JSON string, and hands back the object — or null on empty input / any
  /// failure. [context] carries the device-local values the prompt needs.
  Future<Map<String, dynamic>?> _extract(
    String operation,
    String transcript, {
    Map<String, dynamic>? context,
  }) async {
    if (transcript.trim().isEmpty) return null;
    try {
      final raw = await _bridge.complete(
        operation: operation,
        input: transcript,
        context: context,
      );
      if (raw.trim().isEmpty) return null;
      return jsonDecode(raw) as Map<String, dynamic>;
    } on RateLimitFailure catch (e) {
      // Контракт держим — наружу отдаём null, иначе шаг упадёт вместо того
      // чтобы дать заполнить поле руками. Но про лимит сообщаем отдельно:
      // молчаливый null здесь неотличим от «не разобрала».
      GptExtractors.reportRateLimit(e);
      return null;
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

  @override
  Future<DateTime?> date(String t) async {
    final json = await _extract('daisy_date', t, context: {'today': _today});
    return _parseDate(json?['date'] as String?);
  }

  @override
  Future<TimeOfDay?> time(String t) async {
    final json = await _extract('daisy_time', t, context: {'now': _clock});
    return _parseTime(json?['time'] as String?);
  }

  @override
  Future<TimeRange?> timeRange(String t) async {
    final json = await _extract('daisy_time_range', t);
    final from = _parseTime(json?['from'] as String?);
    final to = _parseTime(json?['to'] as String?);
    // Need both ends; a partial range lets the user finish it on the picker.
    if (from != null && to != null) return TimeRange(from: from, to: to);
    return null;
  }

  @override
  Future<double?> amount(String t) async {
    final json = await _extract('daisy_amount', t);
    return (json?['amount'] as num?)?.toDouble();
  }

  @override
  Future<String?> priority(String t) async {
    final json = await _extract('daisy_priority', t);
    return json?['priority'] as String?;
  }

  @override
  Future<String?> location(String t) async {
    final json = await _extract('daisy_location', t);
    return _trimOrNull(json?['location'] as String?);
  }

  @override
  Future<String?> subcategory(String t) async {
    final json = await _extract('daisy_subcategory', t);
    return json?['subcategory'] as String?;
  }

  @override
  Future<String?> contact(String t) async {
    final json = await _extract('daisy_contact', t);
    return _trimOrNull(json?['contact'] as String?);
  }

  @override
  Future<String?> habitName(String t) async {
    final json = await _extract('daisy_habit', t);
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
