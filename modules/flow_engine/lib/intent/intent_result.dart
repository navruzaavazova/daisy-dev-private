import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/social/contacts_stub.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flutter/material.dart' show TimeOfDay;

sealed class IntentResult {
  const IntentResult();
}

class SocialIntent extends IntentResult {
  const SocialIntent({
    this.rawContactName,
    this.subcategory,
    this.date,
    this.time,
    this.location,
    this.notes,
  });

  final String? rawContactName;
  final String? subcategory;
  final DateTime? date;
  final TimeOfDay? time;
  final String? location;
  final String? notes;

  bool get isComplete =>
      rawContactName != null && date != null && time != null;

  MeetingData toFlowData() => MeetingData(
        subcategory: subcategory,
        rawContactName: rawContactName,
        // Resolve the spoken name against the contact list once, here, so the
        // engine sees `contact` already filled when there's an unambiguous
        // match and skips the contact step entirely. If the match fails the
        // widget falls back to manual selection with the prefill still shown.
        contact: findContactMatch(rawContactName),
        scheduledDate: date,
        scheduledTime: time,
        location: location,
        notes: notes,
        source: InputSource.voice,
      );
}

class FinanceIntent extends IntentResult {
  const FinanceIntent({this.goal, this.budget, this.notes});

  final String? goal;
  final double? budget;
  final String? notes;

  bool get isComplete => goal != null && budget != null;

  FinanceData toFlowData() => FinanceData(
        goal: goal,
        budget: budget,
        notes: notes,
        source: InputSource.voice,
      );
}

class TaskIntent extends IntentResult {
  const TaskIntent({this.title, this.dueDate, this.priority});

  final String? title;
  final DateTime? dueDate;
  final TaskPriority? priority;

  bool get isComplete => title != null && dueDate != null;

  TaskData toFlowData() => TaskData(
        title: title,
        dueDate: dueDate,
        priority: priority,
        source: InputSource.voice,
      );
}

class RelaxIntent extends IntentResult {
  const RelaxIntent({
    this.habitName,
    this.date,
    this.timeFrom,
    this.timeTo,
    this.notes,
  });

  final String? habitName;
  final DateTime? date;
  final TimeOfDay? timeFrom;
  final TimeOfDay? timeTo;
  final String? notes;

  bool get isComplete =>
      habitName != null &&
      date != null &&
      timeFrom != null &&
      timeTo != null;

  RelaxData toFlowData() => RelaxData(
        habitName: habitName,
        date: date,
        timeFrom: timeFrom,
        timeTo: timeTo,
        notes: notes,
        source: InputSource.voice,
      );
}

class UnrecognizedIntent extends IntentResult {
  const UnrecognizedIntent(this.rawTranscript);

  final String rawTranscript;
}
