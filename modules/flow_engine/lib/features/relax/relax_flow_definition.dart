import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/time_range.dart';

class HabitNameStep extends FlowStep {
  const HabitNameStep() : super(id: 'relax.habit_name');
}

class RelaxDateStep extends FlowStep {
  const RelaxDateStep() : super(id: 'relax.date');
}

class TimeRangeStep extends FlowStep {
  const TimeRangeStep() : super(id: 'relax.time_range');
}

class RelaxNotesStep extends FlowStep {
  const RelaxNotesStep() : super(id: 'relax.notes', isOptional: true);
}

class RelaxFlowDefinition extends FlowDefinition<RelaxData> {
  const RelaxFlowDefinition();

  @override
  CategoryId get categoryId => CategoryId.relax;

  @override
  List<FlowStep> get steps => const [
        HabitNameStep(),
        RelaxDateStep(),
        TimeRangeStep(),
        RelaxNotesStep(),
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
        HabitNameStep() => current.copyWith(habitName: payload as String),
        RelaxDateStep() => current.copyWith(date: payload as DateTime),
        TimeRangeStep() => () {
            final r = payload as TimeRange;
            return current.copyWith(timeFrom: r.from, timeTo: r.to);
          }(),
        RelaxNotesStep() => current.copyWith(notes: payload as String),
        _ => current,
      };

  @override
  FlowStep? nextStep(FlowStep current, RelaxData data) {
    if (data.missingRequiredStepIds.isNotEmpty) {
      final nextMissingId = data.missingRequiredStepIds.first;
      return steps.firstWhere((s) => s.id == nextMissingId);
    }
    final index = steps.indexOf(current);
    if (index < steps.length - 1) {
      final next = steps[index + 1];
      if (next.isOptional && canEnter(next, data)) return next;
    }
    return null;
  }

  @override
  bool canEnter(FlowStep step, RelaxData data) => switch (step) {
        HabitNameStep() => data.habitName == null,
        RelaxDateStep() => data.date == null,
        TimeRangeStep() => data.timeFrom == null || data.timeTo == null,
        RelaxNotesStep() => true,
        _ => true,
      };

  @override
  FlowStep? recoveryFor(FlowStep failedStep, RelaxData data) =>
      switch (failedStep) {
        RelaxDateStep() => const HabitNameStep(),
        TimeRangeStep() => const RelaxDateStep(),
        _ => const HabitNameStep(),
      };

  @override
  String? validate(FlowStep step, RelaxData current, Object payload) {
    return switch (step) {
      TimeRangeStep() when payload is TimeRange &&
              _toMinutes(payload.from) >= _toMinutes(payload.to) =>
        'End time must be after start time',
      _ => null,
    };
  }

  int _toMinutes(t) => t.hour * 60 + t.minute;

  @override
  StepConfig configFor(FlowStep step, RelaxData data) => switch (step) {
        HabitNameStep() => const StepConfig(
            question: 'What habit do you want to schedule?',
            showBack: false,
          ),
        RelaxDateStep() => StepConfig(
            question: 'When do you want to do it?',
            hint: data.habitName,
          ),
        TimeRangeStep() => const StepConfig(
            question: 'From when to when?',
          ),
        RelaxNotesStep() => const StepConfig(
            question: 'Any notes to add?',
            ctaLabel: 'Add note',
            showSkip: true,
          ),
        _ => const StepConfig(question: ''),
      };
}
