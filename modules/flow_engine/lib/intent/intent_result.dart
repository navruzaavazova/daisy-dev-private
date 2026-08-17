import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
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
    this.title,
    this.date,
    this.time,
    this.notes,
  });

  final String? rawContactName;
  final String? subcategory;
  final String? title;
  final DateTime? date;
  final TimeOfDay? time;
  final String? notes;

  MeetingData toFlowData() => MeetingData(
        // Neither the group nor the contact is preseeded: both must be resolved
        // against backend data (groups, then that group's members), so the user
        // always picks them. The spoken category label and contact name ride
        // along only as UI hints (the contact-search prefill).
        rawContactName: rawContactName,
        title: title,
        scheduledDate: date,
        scheduledTime: time,
        notes: notes,
        source: InputSource.voice,
      );
}

class FinanceIntent extends IntentResult {
  const FinanceIntent({this.goal, this.budget, this.targetDate});

  final String? goal;
  final double? budget;

  /// The date the user said they want the goal met by, when they said one.
  ///
  /// Finance was the only category with no date here, while social, tasks and
  /// relax all carried one — so "save for an RTX 5070 **by 31 December**" had
  /// nowhere to put the date and it was dropped on the floor. Null still means
  /// "the user didn't say"; `FinanceFlowDefinition.withDefaults` supplies the
  /// fallback, and never overwrites a real answer.
  final DateTime? targetDate;

  /// Mirrors what the flow's steps collect. The target date is not a step and
  /// has a default, so it does not gate completeness.
  bool get isComplete => goal != null && budget != null;

  FinanceData toFlowData() => FinanceData(
        goal: goal,
        budget: budget,
        targetDate: targetDate,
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

  bool get isComplete => habitName != null && date != null && timeFrom != null && timeTo != null;

  RelaxData toFlowData() => RelaxData(
        title: habitName,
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
