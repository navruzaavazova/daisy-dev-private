import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart' show TimeOfDay;

/// Intent classifier backed by the AI **bridge** (`/ai/complete`,
/// `operation: daisy_intent`). Drop-in replacement for `OpenAiIntentExtractor`:
/// same `IntentExtractor` interface, same output parsing — only the prompt now
/// lives on the backend, so it can be tuned without an app release. The client
/// sends the transcript + device-local date/time as `context`.
class BackendIntentExtractor implements IntentExtractor {
  const BackendIntentExtractor(this._bridge);

  final AiBridgeService _bridge;

  static const _operation = 'daisy_intent';
  static const _relaxFieldsOperation = 'daisy_relax_fields';

  @override
  Future<IntentResult> extract(String transcript, {CategoryId? expected}) async {
    final now = DateTime.now();
    final today =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final clock =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    // Relax entry point: the category is already known (mic pressed on the
    // relaxation screen), so extract relax fields directly rather than running
    // the general classifier — it reads relax as future planning and would send
    // "I watched youtube from 1 to 3pm" into tasks.
    if (expected == CategoryId.relax) {
      final raw = await _bridge.complete(
        operation: _relaxFieldsOperation,
        input: transcript,
        context: {'today': today, 'now': clock},
      );
      return _parseRelaxFields(jsonDecode(raw) as Map<String, dynamic>);
    }

    final raw = await _bridge.complete(
      operation: _operation,
      input: transcript,
      context: {'today': today, 'now': clock},
    );

    final json = jsonDecode(raw) as Map<String, dynamic>;
    return _parse(json, transcript);
  }

  RelaxIntent _parseRelaxFields(Map<String, dynamic> json) => RelaxIntent(
        habitName: json['habitName'] as String?,
        date: _parseDate(json['date'] as String?),
        timeFrom: _parseTime(json['timeFrom'] as String?),
        timeTo: _parseTime(json['timeTo'] as String?),
        notes: json['notes'] as String?,
      );

  IntentResult _parse(Map<String, dynamic> json, String transcript) {
    final category = json['category'] as String?;
    switch (category) {
      case 'social':
        final p = json['social'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return SocialIntent(
          subcategory: p['subcategory'] as String?,
          rawContactName: p['rawContactName'] as String?,
          title: p['title'] as String?,
          date: _parseDate(p['date'] as String?),
          time: _parseTime(p['time'] as String?),
          notes: p['notes'] as String?,
        );
      case 'finance':
        final p = json['finance'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return FinanceIntent(
          goal: p['goal'] as String?,
          budget: (p['budget'] as num?)?.toDouble(),
          // `targetDate` is canonical; `date` is accepted because the prompt
          // that produces this JSON lives on the backend and ships separately,
          // so the two cannot be changed atomically. Reading both means whichever
          // key the prompt settles on works without another app release.
          targetDate: _parseDate(
            (p['targetDate'] ?? p['date']) as String?,
          ),
        );
      case 'tasks':
        final p = json['tasks'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return TaskIntent(
          title: p['title'] as String?,
          dueDate: _parseDate(p['dueDate'] as String?),
          priority: _parsePriority(p['priority'] as String?),
        );
      case 'relax':
        final p = json['relax'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return RelaxIntent(
          habitName: p['habitName'] as String?,
          date: _parseDate(p['date'] as String?),
          timeFrom: _parseTime(p['timeFrom'] as String?),
          timeTo: _parseTime(p['timeTo'] as String?),
          notes: p['notes'] as String?,
        );
      default:
        return UnrecognizedIntent(transcript);
    }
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
    if (h == null || m == null) return null;
    if (h < 0 || h > 23 || m < 0 || m > 59) return null;
    return TimeOfDay(hour: h, minute: m);
  }

  static TaskPriority? _parsePriority(String? s) => switch (s) {
        'low' => TaskPriority.low,
        'medium' => TaskPriority.medium,
        'high' => TaskPriority.high,
        _ => null,
      };
}
