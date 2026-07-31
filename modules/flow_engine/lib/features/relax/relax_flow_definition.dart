import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class RelaxTitleStep extends FlowStep {
  const RelaxTitleStep() : super(id: 'relax.title');
}

class TimeRangeStep extends FlowStep {
  const TimeRangeStep() : super(id: 'relax.time_range');
}

/// Final step: picks the sub-category and doubles as the summary — the title
/// is the headline, the times stay editable and its CTA submits the flow.
class RelaxSubcategoryStep extends FlowStep {
  const RelaxSubcategoryStep() : super(id: 'relax.subcategory');
}

class RelaxFlowDefinition extends FlowDefinition<RelaxData> {
  const RelaxFlowDefinition();

  @override
  CategoryId get categoryId => CategoryId.relax;

  // The subcategory step's "Add Activity" button is the user's commit; there's
  // no separate confirmation screen — the host shows a success modal on
  // FlowComplete. Same arrangement as the tasks flow.
  @override
  bool get requiresConfirmation => false;

  @override
  List<FlowStep> get steps => const [
        RelaxTitleStep(),
        TimeRangeStep(),
        RelaxSubcategoryStep(),
      ];

  @override
  RelaxData get initialData => const RelaxData();

  @override
  RelaxData onStepCompleted(
    FlowStep step,
    RelaxData current,
    Object payload,
  ) =>
      switch (step) {
        RelaxTitleStep() => current.copyWith(title: payload as String),
        TimeRangeStep() => switch (payload) {
            final TimeRange r => current.copyWith(timeFrom: r.from, timeTo: r.to),
            _ => current,
          },
        RelaxSubcategoryStep() => switch (payload) {
            // The summary submits the picked chip together with the title and
            // times as they stand on that screen.
            final RelaxActivitySubmission s => current.copyWith(
                title: s.title,
                subCategory: s.subcategory.name,
                subCategoryId: s.subcategory.id,
                timeFrom: s.timeFrom,
                timeTo: s.timeTo,
              ),
            final RelaxSubcategory c => current.copyWith(
                subCategory: c.name,
                subCategoryId: c.id,
              ),
            // Anything else (e.g. a bare spoken label) is rejected by
            // [validate] before it reaches here — it would otherwise finalize
            // the flow without a backend sub_category id.
            _ => current,
          },
        _ => current,
      };

  // Unused by FlowBloc (it walks `steps` itself via `_nextEnterable`), but the
  // member is abstract. Deliberately loops instead of `firstWhere` so a stale
  // id can never throw StateError.
  @override
  FlowStep? nextStep(FlowStep current, RelaxData data) {
    final missing = data.missingRequiredStepIds;
    if (missing.isNotEmpty) {
      for (final step in steps) {
        if (step.id == missing.first) return step;
      }
      return null;
    }
    final index = steps.indexOf(current);
    if (index >= 0 && index < steps.length - 1) {
      final next = steps[index + 1];
      if (next.isOptional && canEnter(next, data)) return next;
    }
    return null;
  }

  @override
  bool canEnter(FlowStep step, RelaxData data) => switch (step) {
        RelaxTitleStep() => data.title == null,
        TimeRangeStep() => data.timeFrom == null || data.timeTo == null,
        // Keyed on the backend id — a spoken label isn't enough, the submitter
        // needs the resolved sub_category.
        RelaxSubcategoryStep() => data.subCategoryId == null,
        _ => true,
      };

  @override
  FlowStep? recoveryFor(FlowStep failedStep, RelaxData data) => switch (failedStep) {
        TimeRangeStep() => const RelaxTitleStep(),
        RelaxSubcategoryStep() => const TimeRangeStep(),
        _ => const RelaxTitleStep(),
      };

  // Defensive backstop only: both time-bearing steps disable their own CTA
  // until the range is valid, so a failure here (which wipes the pane for a
  // FailureView) should never be part of the normal path.
  @override
  String? validate(FlowStep step, RelaxData current, Object payload) {
    return switch (step) {
      TimeRangeStep() when payload is TimeRange && _toMinutes(payload.from) >= _toMinutes(payload.to) =>
        'End time must be after start time',
      RelaxSubcategoryStep()
          when payload is RelaxActivitySubmission && _toMinutes(payload.timeFrom) >= _toMinutes(payload.timeTo) =>
        'End time must be after start time',
      // The last step has no successor, so FlowBloc terminates on ANY accepted
      // payload here regardless of `isComplete`. A bare label (voice/preseed)
      // carries no backend id, so letting it through would finalize the flow
      // and hand the submitter data it has to reject.
      RelaxSubcategoryStep() when payload is! RelaxActivitySubmission && payload is! RelaxSubcategory =>
        'Pick a category to continue',
      _ => null,
    };
  }

  int _toMinutes(TimeOfDay t) => t.hour * 60 + t.minute;

  @override
  StepConfig configFor(FlowStep step, RelaxData data) => switch (step) {
        // Reuses the tasks TitleStepWidget: `minWords` relaxes its 3-word gate
        // and `currentTitle` seeds it (its TaskData fallback can't see
        // RelaxData). No `selectedDate` — there is no date step to go back to.
        RelaxTitleStep() => StepConfig(
            question: 'What did you do?',
            ctaLabel: 'Continue',
            showBack: false,
            // The step owns a text field, so the bar's keyboard toggle would
            // just duplicate it — mic only.
            hidesKeyboardToggle: true,
            // "I read a book from 2 to 3pm" should land on the summary rather
            // than dumping the whole sentence into the title and then asking
            // for the time it already contained.
            seedsFromVoiceIntent: true,
            extras: {
              'minWords': 1,
              'hintText': 'e.g. read book',
              if (data.title != null) 'currentTitle': data.title!,
            },
          ),
        TimeRangeStep() => const StepConfig(
            question: 'Enter time, Any Guess',
            ctaLabel: 'Continue',
            hidesKeyboardToggle: true,
          ),
        RelaxSubcategoryStep() => StepConfig(
            question: data.title ?? '',
            ctaLabel: 'Add Activity',
            hidesPetal: true,
            hidesKeyboardToggle: true,
          ),
        _ => const StepConfig(question: ''),
      };
}
