import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/social/meeting_flow_definition.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/services/gpt_extractor_service.dart';

class VoiceStepProcessor {
  VoiceStepProcessor._();

  static Future<Object?> process({
    required FlowStep step,
    required String transcript,
  }) =>
      switch (step) {
        // Social
        // Groups are dynamic (backend) and need their id, so a bare category
        // name can't complete this step. SubcategoryStepWidget matches the
        // spoken word against the loaded groups and selects the real one.
        SubcategoryStep() => Future<Object?>.value(null),
        // Attendees are multi-select and come from the chosen group's members
        // (backend), so there's nothing to resolve from a transcript — return
        // null and let the user tap to pick one or more from the list.
        ContactStep() => Future<Object?>.value(null),
        DateStep() => GptExtractors.date(transcript),
        // Filled live in TimeStepWidget — return null so the engine doesn't
        // auto-advance; the widget parses the transcript, prefills the picker
        // field, and submits when the user confirms via Continue.
        TimeStep() => Future<Object?>.value(null),
        LocationStep() => GptExtractors.location(transcript),
        // Filled live in the (reused) title widget — return null so the engine
        // doesn't auto-advance; the widget prefills and the user confirms.
        NotesStep() => Future<Object?>.value(null),

        // Finance
        GoalStep() => Future<Object?>.value(transcript),
        BudgetStep() => GptExtractors.amount(transcript),
        FinanceNotesStep() => Future<Object?>.value(transcript),

        // Tasks
        // Title is filled live in TitleStepWidget — return null so the
        // engine doesn't auto-advance; the widget submits when the user
        // confirms via Continue / IME action.
        TitleStep() => Future<Object?>.value(null),
        DueDateStep() => GptExtractors.date(transcript),
        // Filled live in TaskTimeStepWidget (prefilled + voice-adjustable) —
        // return null so the engine doesn't auto-advance; the widget submits.
        TaskTimeStep() => Future<Object?>.value(null),
        PriorityStep() => _priorityFromTranscript(transcript),

        // Relax
        // Filled live in the (reused) title widget — the user confirms.
        RelaxTitleStep() => Future<Object?>.value(null),
        // TimeRangeStepWidget calls GptExtractors.timeRange itself and
        // prefills both fields; Continue is the commit.
        TimeRangeStep() => Future<Object?>.value(null),
        // Needs a resolved backend sub_category id, so a bare label can't
        // complete the step. RelaxSummaryStepWidget preselects a matching chip
        // and Add Activity stays the commit.
        RelaxSubcategoryStep() => Future<Object?>.value(null),
        _ => Future<Object?>.value(null),
      };

  static Future<TaskPriority?> _priorityFromTranscript(String t) async {
    final raw = await GptExtractors.priority(t);
    return switch (raw?.toLowerCase()) {
      'low' => TaskPriority.low,
      'medium' || 'med' || 'normal' => TaskPriority.medium,
      'high' || 'urgent' => TaskPriority.high,
      _ => null,
    };
  }
}
