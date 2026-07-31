import 'package:flow_engine/features/relax/relax_kind.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class RelaxData extends FlowData {
  const RelaxData({
    this.id,
    this.title,
    this.date,
    this.timeFrom,
    this.timeTo,
    this.kind,
    this.notes,
    this.source = InputSource.keyboard,
  });

  /// Populated by the submitter once the backend assigns one.
  final int? id;

  final String? title;

  /// Only ever supplied by a voice intent — there is no date step. The
  /// submitter falls back to today when it's null.
  final DateTime? date;

  final TimeOfDay? timeFrom;
  final TimeOfDay? timeTo;

  /// Тип отдыха — то, что `POST /relaxation/sessions/` ждёт в `kind`, поэтому
  /// он же и гейт завершённости флоу.
  final RelaxKind? kind;

  /// Voice-supplied only; no step collects it and the create request ignores
  /// it. Kept because [RelaxIntent.toFlowData] maps it.
  final String? notes;

  @override
  final InputSource source;

  RelaxData copyWith({
    int? id,
    String? title,
    DateTime? date,
    TimeOfDay? timeFrom,
    TimeOfDay? timeTo,
    RelaxKind? kind,
    String? notes,
    InputSource? source,
  }) =>
      RelaxData(
        id: id ?? this.id,
        title: title ?? this.title,
        date: date ?? this.date,
        timeFrom: timeFrom ?? this.timeFrom,
        timeTo: timeTo ?? this.timeTo,
        kind: kind ?? this.kind,
        notes: notes ?? this.notes,
        source: source ?? this.source,
      );

  // [date] is deliberately not required: no step collects it, so gating on it
  // would keep a keyboard flow permanently incomplete.
  @override
  bool get isComplete => title != null && timeFrom != null && timeTo != null && kind != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (title == null) 'relax.title',
        if (timeFrom == null || timeTo == null) 'relax.time_range',
        if (kind == null) 'relax.kind',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'relax',
        'id': id,
        'title': title,
        'date': date?.toIso8601String().split('T').first,
        'time_from': _formatTime(timeFrom),
        'time_to': _formatTime(timeTo),
        'kind': kind?.apiValue,
        'notes': notes,
        'source': source.name,
      };

  static String? _formatTime(TimeOfDay? t) {
    if (t == null) return null;
    return '${t.hour.toString().padLeft(2, '0')}:'
        '${t.minute.toString().padLeft(2, '0')}';
  }
}

/// Payload of the final summary step: everything as it stands on that screen —
/// the chosen kind plus the title and times, all editable there.
class RelaxSessionSubmission {
  const RelaxSessionSubmission({
    required this.kind,
    required this.title,
    required this.timeFrom,
    required this.timeTo,
  });

  final RelaxKind kind;
  final String title;
  final TimeOfDay timeFrom;
  final TimeOfDay timeTo;
}
