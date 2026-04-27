import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_event.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FlowBloc<D extends FlowData> extends Bloc<FlowEvent, FlowState<D>> {
  FlowBloc({required this.definition}) : super(FlowIdle<D>()) {
    on<FlowStarted>(_onFlowStarted);
    on<FlowStartedWithData>(_onFlowStartedWithData);
    on<StepCompleted>(_onStepCompleted);
    on<BackRequested>(_onBackRequested);
    on<StepSkipped>(_onStepSkipped);
    on<ErrorOccurred>(_onErrorOccurred);
    on<FlowConfirmed>(_onFlowConfirmed);
    on<FlowReset>(_onFlowReset);
  }

  final FlowDefinition<D> definition;

  void start() => add(const FlowStarted());

  void startWithData(D preseeded) => add(FlowStartedWithData(preseeded));

  void _onFlowStarted(FlowStarted event, Emitter<FlowState<D>> emit) {
    final first = _firstEnterable(definition.steps, definition.initialData);
    if (first == null) {
      emit(FlowReadyToConfirm<D>(definition.initialData));
      return;
    }
    emit(
      FlowActive<D>(
        currentStep: first,
        collectedData: definition.initialData,
        backStack: const [],
        config: definition.configFor(first, definition.initialData),
      ),
    );
  }

  void _onFlowStartedWithData(
    FlowStartedWithData event,
    Emitter<FlowState<D>> emit,
  ) {
    final preseeded = event.data as D;
    if (preseeded.isComplete) {
      emit(FlowReadyToConfirm<D>(preseeded));
      return;
    }
    final firstMissing = _firstMissingStep(preseeded);
    if (firstMissing == null) {
      emit(FlowReadyToConfirm<D>(preseeded));
      return;
    }
    emit(
      FlowActive<D>(
        currentStep: firstMissing,
        collectedData: preseeded,
        backStack: const [],
        config: definition.configFor(firstMissing, preseeded),
      ),
    );
  }

  void _onStepCompleted(StepCompleted event, Emitter<FlowState<D>> emit) {
    final current = state;
    if (current is! FlowActive<D>) return;

    final error = definition.validate(
      current.currentStep,
      current.collectedData,
      event.payload,
    );
    if (error != null) {
      emit(
        FlowFailed<D>(
          reason: error,
          partialData: current.collectedData,
          recoveryStep: current.currentStep,
        ),
      );
      return;
    }

    final newData = definition.onStepCompleted(
      current.currentStep,
      current.collectedData,
      event.payload,
    );

    if (newData.isComplete) {
      emit(FlowReadyToConfirm<D>(newData));
      return;
    }

    final next = _nextEnterable(current.currentStep, newData);
    if (next == null) {
      emit(FlowReadyToConfirm<D>(newData));
      return;
    }

    emit(
      current.copyWith(
        currentStep: next,
        collectedData: newData,
        backStack: [...current.backStack, current.currentStep],
        config: definition.configFor(next, newData),
        isProcessing: false,
      ),
    );
  }

  void _onBackRequested(BackRequested event, Emitter<FlowState<D>> emit) {
    final current = state;
    if (current is! FlowActive<D>) return;

    if (current.backStack.isEmpty) {
      emit(FlowIdle<D>());
      return;
    }

    final previous = current.backStack.last;
    emit(
      current.copyWith(
        currentStep: previous,
        backStack: current.backStack.sublist(0, current.backStack.length - 1),
        config: definition.configFor(previous, current.collectedData),
      ),
    );
  }

  void _onStepSkipped(StepSkipped event, Emitter<FlowState<D>> emit) {
    final current = state;
    if (current is! FlowActive<D>) return;
    if (!current.currentStep.isOptional) return;

    final newData = definition.onStepSkipped(
      current.currentStep,
      current.collectedData,
    );

    final next = _nextEnterable(current.currentStep, newData);
    if (next == null || newData.isComplete) {
      emit(FlowReadyToConfirm<D>(newData));
      return;
    }

    emit(
      current.copyWith(
        currentStep: next,
        collectedData: newData,
        backStack: [...current.backStack, current.currentStep],
        config: definition.configFor(next, newData),
      ),
    );
  }

  void _onErrorOccurred(ErrorOccurred event, Emitter<FlowState<D>> emit) {
    final current = state;
    if (current is! FlowActive<D>) return;

    final recovery = event.isRecoverable
        ? definition.recoveryFor(current.currentStep, current.collectedData)
        : null;

    emit(
      FlowFailed<D>(
        reason: event.reason,
        partialData: current.collectedData,
        recoveryStep: recovery,
      ),
    );
  }

  void _onFlowConfirmed(FlowConfirmed event, Emitter<FlowState<D>> emit) {
    final current = state;
    if (current is! FlowReadyToConfirm<D>) return;
    emit(FlowComplete<D>(current.finalData));
  }

  void _onFlowReset(FlowReset event, Emitter<FlowState<D>> emit) {
    emit(FlowIdle<D>());
  }

  FlowStep? _nextEnterable(FlowStep current, D data) {
    final index = definition.steps.indexOf(current);
    final remaining = definition.steps.sublist(index + 1);

    for (final step in remaining) {
      if (definition.canEnter(step, data)) return step;
      if (!step.isOptional) return step;
    }
    return null;
  }

  FlowStep? _firstMissingStep(D data) {
    final missingIds = data.missingRequiredStepIds.toSet();
    for (final step in definition.steps) {
      if (missingIds.contains(step.id)) return step;
    }
    return _firstEnterable(definition.steps, data);
  }

  FlowStep? _firstEnterable(List<FlowStep> steps, D data) {
    for (final step in steps) {
      if (definition.canEnter(step, data)) return step;
      if (!step.isOptional) return step;
    }
    return null;
  }
}
