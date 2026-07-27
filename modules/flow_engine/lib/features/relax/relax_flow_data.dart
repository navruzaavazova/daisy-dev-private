import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class RelaxData extends FlowData {
  const RelaxData({
    this.id,
    this.title,
    this.date,
    this.timeFrom,
    this.timeTo,
    this.subCategory,
    this.subCategoryId,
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

  /// Display label of the chosen sub-category.
  final String? subCategory;

  /// Backend sub-category id behind [subCategory] — this, not the label, is
  /// what `POST /api/v1/activities/` needs, so it's the completion gate.
  final int? subCategoryId;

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
    String? subCategory,
    int? subCategoryId,
    String? notes,
    InputSource? source,
  }) =>
      RelaxData(
        id: id ?? this.id,
        title: title ?? this.title,
        date: date ?? this.date,
        timeFrom: timeFrom ?? this.timeFrom,
        timeTo: timeTo ?? this.timeTo,
        subCategory: subCategory ?? this.subCategory,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        notes: notes ?? this.notes,
        source: source ?? this.source,
      );

  // [date] is deliberately not required: no step collects it, so gating on it
  // would keep a keyboard flow permanently incomplete.
  @override
  bool get isComplete => title != null && timeFrom != null && timeTo != null && subCategoryId != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (title == null) 'relax.title',
        if (timeFrom == null || timeTo == null) 'relax.time_range',
        if (subCategoryId == null) 'relax.subcategory',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'relax',
        'id': id,
        'title': title,
        'date': date?.toIso8601String().split('T').first,
        'time_from': _formatTime(timeFrom),
        'time_to': _formatTime(timeTo),
        'sub_category': subCategory,
        'sub_category_id': subCategoryId,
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
/// the chosen sub-category plus the title and times, all editable there.
class RelaxActivitySubmission {
  const RelaxActivitySubmission({
    required this.subcategory,
    required this.title,
    required this.timeFrom,
    required this.timeTo,
  });

  final RelaxSubcategory subcategory;
  final String title;
  final TimeOfDay timeFrom;
  final TimeOfDay timeTo;
}
