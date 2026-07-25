import 'package:flow_engine/flow_data.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class RelaxData extends FlowData {
  const RelaxData({
    this.title,
    this.date,
    this.timeFrom,
    this.timeTo,
    this.subCategory,
    this.notes,
    this.source = InputSource.keyboard,
  });

  final String? title;
  final DateTime? date;
  final TimeOfDay? timeFrom;
  final TimeOfDay? timeTo;
  final String? subCategory;
  final String? notes;

  @override
  final InputSource source;

  RelaxData copyWith({
    String? title,
    DateTime? date,
    TimeOfDay? timeFrom,
    TimeOfDay? timeTo,
    final String? subCategory,
    String? notes,
    InputSource? source,
  }) =>
      RelaxData(
        title: title ?? this.title,
        date: date ?? this.date,
        timeFrom: timeFrom ?? this.timeFrom,
        timeTo: timeTo ?? this.timeTo,
        notes: notes ?? this.notes,
        subCategory: subCategory ?? this.subCategory,
        source: source ?? this.source,
      );

  @override
  bool get isComplete => title != null && date != null && timeFrom != null && timeTo != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (title == null) 'relax.title',
        if (date == null) 'relax.date',
        if(subCategory == null) 'relax.subCategory',
        if (timeFrom == null || timeTo == null) 'relax.time_range',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'relax',
        'title': title,
        'date': date?.toIso8601String().split('T').first,
        'time_from': _formatTime(timeFrom),
        'time_to': _formatTime(timeTo),
        'subCategory': subCategory,
        'notes': notes,
        'source': source.name,
      };

  static String? _formatTime(TimeOfDay? t) {
    if (t == null) return null;
    return '${t.hour.toString().padLeft(2, '0')}:'
        '${t.minute.toString().padLeft(2, '0')}';
  }
}
