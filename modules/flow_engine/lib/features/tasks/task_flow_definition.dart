import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/time_range.dart';

class TitleStep extends FlowStep {
  const TitleStep() : super(id: 'tasks.title');
}

class DueDateStep extends FlowStep {
  const DueDateStep() : super(id: 'tasks.due_date');
}

class TaskTimeStep extends FlowStep {
  const TaskTimeStep() : super(id: 'tasks.time');
}

class PriorityStep extends FlowStep {
  const PriorityStep() : super(id: 'tasks.priority', isOptional: true);
}

class TaskFlowDefinition extends FlowDefinition<TaskData> {
  const TaskFlowDefinition();

  @override
  CategoryId get categoryId => CategoryId.tasks;

  // Show a review/confirm step before committing: the user reviews the task and
  // taps Confirm, then the host shows the success modal on FlowComplete.
  @override
  bool get requiresConfirmation => true;

  @override
  List<FlowStep> get steps => const [
        DueDateStep(),
        TaskTimeStep(),
        TitleStep(),
        PriorityStep(),
      ];

  @override
  TaskData get initialData => const TaskData();

  @override
  TaskData onStepCompleted(FlowStep step, TaskData current, Object payload) =>
      switch (step) {
        TitleStep() => current.copyWith(title: payload as String),
        DueDateStep() => current.copyWith(dueDate: payload as DateTime),
        TaskTimeStep() => current.copyWith(
            startTime: (payload as TimeRange).from,
            endTime: payload.to,
          ),
        PriorityStep() => current.copyWith(priority: payload as TaskPriority),
        _ => current,
      };

  @override
  FlowStep? nextStep(FlowStep current, TaskData data) {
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
  bool canEnter(FlowStep step, TaskData data) => switch (step) {
        TitleStep() => data.title == null,
        DueDateStep() => data.dueDate == null,
        TaskTimeStep() => data.startTime == null || data.endTime == null,
        PriorityStep() => true,
        _ => true,
      };

  @override
  FlowStep? recoveryFor(FlowStep failedStep, TaskData data) =>
      switch (failedStep) {
        TitleStep() => const TaskTimeStep(),
        TaskTimeStep() => const DueDateStep(),
        PriorityStep() => const TitleStep(),
        _ => const DueDateStep(),
      };

  @override
  String? validate(FlowStep step, TaskData current, Object payload) {
    return switch (step) {
      TitleStep() when payload is String && payload.trim().isEmpty =>
        'Title cannot be empty',
      TaskTimeStep() when payload is TimeRange && !_endAfterStart(payload) =>
        'End time must be after the start time',
      _ => null,
    };
  }

  bool _endAfterStart(TimeRange range) {
    final start = range.from.hour * 60 + range.from.minute;
    final end = range.to.hour * 60 + range.to.minute;
    return end > start;
  }

  @override
  StepConfig configFor(FlowStep step, TaskData data) => switch (step) {
        DueDateStep() => const StepConfig(
            question: 'When is it due?',
            showBack: false,
          ),
        TaskTimeStep() => const StepConfig(
            question: 'What time?',
            ctaLabel: 'Continue',
          ),
        TitleStep() => const StepConfig(
            question: 'What needs doing?',
            ctaLabel: 'Add Task',
          ),
        PriorityStep() => const StepConfig(
            question: 'How urgent is it?',
            ctaLabel: 'Set priority',
            showSkip: true,
          ),
        _ => const StepConfig(question: ''),
      };
}
