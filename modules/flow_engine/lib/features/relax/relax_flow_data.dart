import 'package:flow_engine/flow_data.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class RelaxData extends FlowData {
  const RelaxData({
    this.habitName,
    this.date,
    this.timeFrom,
    this.timeTo,
    this.notes,
    this.source = InputSource.keyboard,
  });

  final String? habitName;
  final DateTime? date;
  final TimeOfDay? timeFrom;
  final TimeOfDay? timeTo;
  final String? notes;

  @override
  final InputSource source;

  RelaxData copyWith({
    String? habitName,
    DateTime? date,
    TimeOfDay? timeFrom,
    TimeOfDay? timeTo,
    String? notes,
    InputSource? source,
  }) =>
      RelaxData(
        habitName: habitName ?? this.habitName,
        date: date ?? this.date,
        timeFrom: timeFrom ?? this.timeFrom,
        timeTo: timeTo ?? this.timeTo,
        notes: notes ?? this.notes,
        source: source ?? this.source,
      );

  @override
  bool get isComplete =>
      habitName != null && date != null && timeFrom != null && timeTo != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (habitName == null) 'relax.habit_name',
        if (date == null) 'relax.date',
        if (timeFrom == null || timeTo == null) 'relax.time_range',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'relax',
        'habit_name': habitName,
        'date': date?.toIso8601String().split('T').first,
        'time_from': _formatTime(timeFrom),
        'time_to': _formatTime(timeTo),
        'notes': notes,
        'source': source.name,
      };

  static String? _formatTime(TimeOfDay? t) {
    if (t == null) return null;
    return '${t.hour.toString().padLeft(2, '0')}:'
        '${t.minute.toString().padLeft(2, '0')}';
  }
}
