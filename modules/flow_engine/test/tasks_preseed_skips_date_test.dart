import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'preseeding a due date (the "+" carries the viewed day) skips the date '
      'step — so the user never taps Today/Tomorrow', () async {
    final bloc = FlowBloc<TaskData>(
      definition: const TaskFlowDefinition(),
      submitter: null,
    );
    addTearDown(bloc.close);

    final viewedDay = DateTime(2026, 7, 16);
    bloc.startWithData(TaskData(dueDate: viewedDay));

    final state = await bloc.stream.firstWhere((s) => s is FlowActive<TaskData>)
        as FlowActive<TaskData>;

    // The flow opens on the TIME step, NOT the date step — the preseeded date is
    // preserved, so the task can never land on the wrong (tomorrow) day.
    expect(state.currentStep.id, 'tasks.time');
    expect(state.currentStep.id, isNot('tasks.due_date'));
    expect(state.collectedData.dueDate, viewedDay);
  });

  test('without a preseeded date, the flow still opens on the date step',
      () async {
    final bloc = FlowBloc<TaskData>(
      definition: const TaskFlowDefinition(),
      submitter: null,
    );
    addTearDown(bloc.close);

    bloc.start();

    final state = await bloc.stream.firstWhere((s) => s is FlowActive<TaskData>)
        as FlowActive<TaskData>;

    expect(state.currentStep.id, 'tasks.due_date');
  });
}
