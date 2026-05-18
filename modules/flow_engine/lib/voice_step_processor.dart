import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/social/contacts_stub.dart';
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
        SubcategoryStep() => GptExtractors.subcategory(transcript),
        // Voice gives a free-text name; resolve it locally against the
        // (stub) contact list. No match → return null so the engine stays
        // on this step and the user can pick from the list manually.
        ContactStep() => Future<Object?>.value(findContactMatch(transcript)),
        DateStep() => GptExtractors.date(transcript),
        TimeStep() => GptExtractors.time(transcript),
        LocationStep() => GptExtractors.location(transcript),
        NotesStep() => Future<Object?>.value(transcript),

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
        PriorityStep() => _priorityFromTranscript(transcript),

        // Relax
        HabitNameStep() => Future<Object?>.value(transcript),
        RelaxDateStep() => GptExtractors.date(transcript),
        TimeRangeStep() => GptExtractors.timeRange(transcript),
        RelaxNotesStep() => Future<Object?>.value(transcript),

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
