import 'package:flow_engine/category_registry.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_event.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network.dart';

class FlowBloc<D extends FlowData> extends Bloc<FlowEvent, FlowState<D>> {
  FlowBloc({
    required this.definition,
    FlowSubmitter<FlowData>? submitter,
  })  : _submitter = submitter ?? CategoryRegistry.tryBuildSubmitter(definition.categoryId),
        super(FlowIdle<D>()) {
    on<FlowStarted>(_onFlowStarted);
    on<FlowStartedWithData>(_onFlowStartedWithData);
    on<FlowDataSeeded>(_onFlowDataSeeded);
    on<StepCompleted>(_onStepCompleted);
    on<BackRequested>(_onBackRequested);
    on<StepSkipped>(_onStepSkipped);
    on<ErrorOccurred>(_onErrorOccurred);
    on<FlowConfirmed>(_onFlowConfirmed);
    on<FlowResubmissionRequested>(_onResubmissionRequested);
    on<FlowReset>(_onFlowReset);
    on<EditRequested>(_onEditRequested);
  }

  final FlowDefinition<D> definition;

  /// Resolved at construction. When non-null, terminal states route through
  /// [_finalize] for an awaited network round-trip before [FlowComplete].
  /// When null, the engine behaves exactly as it did pre-submission: emits
  /// [FlowComplete] directly.
  final FlowSubmitter<FlowData>? _submitter;

  void start() => add(const FlowStarted());

  void startWithData(D preseeded) => add(FlowStartedWithData(preseeded));

  void seedData(D data) => add(FlowDataSeeded(data));

  /// Single fan-out point for "the user finished collecting." Confirmation
  /// flows pause at the confirm sheet first (the submitter fires later, from
  /// `_onFlowConfirmed`); non-confirmation flows go straight through
  /// [_finalize]. Used by every handler that previously emitted FlowComplete
  /// or FlowReadyToConfirm directly — keeps the routing in one place.
  Future<void> _emitTerminal(D data, Emitter<FlowState<D>> emit) async {
    if (definition.requiresConfirmation) {
      emit(FlowReadyToConfirm<D>(data));
      return;
    }
    await _finalize(data, emit);
  }

  /// Routes through the registered submitter when one exists. Emits
  /// [FlowSubmitting] while the network call is in flight, then either
  /// [FlowComplete] (success — using the data returned by the submitter, so
  /// server-assigned fields like `id` ride along) or [FlowFailed] (throw —
  /// the caller's `partialData` is the unmodified input so [FlowResubmissionRequested]
  /// can retry without re-collecting fields).
  ///
  /// Confirmation-required flows are special-cased: we still emit
  /// [FlowReadyToConfirm] first so the user gets a chance to review before
  /// the network request fires (the submitter runs from `_onFlowConfirmed`).
  Future<void> _finalize(D data, Emitter<FlowState<D>> emit) async {
    final submitter = _submitter;
    if (submitter == null) {
      emit(FlowComplete<D>(data));
      return;
    }
    emit(FlowSubmitting<D>(data));
    try {
      final result = await submitter.submit(data);
      emit(FlowComplete<D>(result as D));
    } catch (e) {
      emit(FlowFailed<D>(
        reason: e.toString(),
        // Preserve the typed failure so the UI can render localized, on-brand
        // copy instead of a raw toString().
        failure: e is Failure ? e : null,
        partialData: data,
        recoveryStep: null,
      ));
    }
  }

  Future<void> _onFlowStarted(
    FlowStarted event,
    Emitter<FlowState<D>> emit,
  ) async {
    final first = _firstEnterable(definition.steps, definition.initialData);
    if (first == null) {
      await _emitTerminal(definition.initialData, emit);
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

  Future<void> _onFlowStartedWithData(
    FlowStartedWithData event,
    Emitter<FlowState<D>> emit,
  ) async {
    // Layer the definition's defaults under the preseed. Without this the
    // preseeded path bypasses `initialData` entirely, so any field defaulted
    // there — rather than collected by a step — arrives null at the submitter.
    final preseeded = definition.withDefaults(event.data as D);
    if (preseeded.isComplete) {
      await _emitTerminal(preseeded, emit);
      return;
    }
    final firstMissing = _firstMissingStep(preseeded);
    if (firstMissing == null) {
      await _emitTerminal(preseeded, emit);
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

  /// Обновляет собранные данные, оставляя пользователя на текущем шаге.
  ///
  /// Игнорируется вне [FlowActive]: сидировать нечего, пока шага нет на экране.
  void _onFlowDataSeeded(
    FlowDataSeeded event,
    Emitter<FlowState<D>> emit,
  ) {
    final current = state;
    if (current is! FlowActive<D>) return;

    // Same reasoning as `_onFlowStartedWithData`: seeded data replaces the
    // collected state wholesale, so defaults have to be re-applied under it.
    final seeded = definition.withDefaults(event.data as D);
    emit(
      FlowActive<D>(
        currentStep: current.currentStep,
        collectedData: seeded,
        backStack: current.backStack,
        returnToConfirm: current.returnToConfirm,
        config: definition.configFor(current.currentStep, seeded),
      ),
    );
  }

  Future<void> _onStepCompleted(
    StepCompleted event,
    Emitter<FlowState<D>> emit,
  ) async {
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

    // A single-field edit launched from the confirm screen returns straight
    // back to it with the updated value — no advancing through later steps.
    if (current.returnToConfirm) {
      emit(FlowReadyToConfirm<D>(newData));
      return;
    }

    final next = _nextEnterable(current.currentStep, newData);

    // All required fields are in. Normally we finish here, but a flow can opt
    // to still visit a trailing *optional* step (e.g. the social notes step)
    // so the user can enrich the entry before it's submitted. We only do this
    // for an optional `next` — an already-filled required step must never be
    // re-shown.
    final visitTrailingOptional = definition.collectsTrailingOptionalSteps && next != null && next.isOptional;
    if (newData.isComplete && !visitTrailingOptional) {
      await _emitTerminal(newData, emit);
      return;
    }

    if (next == null) {
      await _emitTerminal(newData, emit);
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

    // Backing out of a field edit launched from the confirm screen returns to
    // the confirm screen (keeping the collected data), not the previous step.
    if (current is FlowActive<D> && current.returnToConfirm) {
      emit(FlowReadyToConfirm<D>(current.collectedData));
      return;
    }

    // Back from the confirm screen itself leaves the flow.
    if (current is FlowReadyToConfirm<D>) {
      emit(FlowIdle<D>());
      return;
    }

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

  Future<void> _onStepSkipped(
    StepSkipped event,
    Emitter<FlowState<D>> emit,
  ) async {
    final current = state;
    if (current is! FlowActive<D>) return;
    if (!current.currentStep.isOptional) return;

    final newData = definition.onStepSkipped(
      current.currentStep,
      current.collectedData,
    );

    // Skipping an optional field while editing from the confirm screen also
    // returns straight back to it.
    if (current.returnToConfirm) {
      emit(FlowReadyToConfirm<D>(newData));
      return;
    }

    final next = _nextEnterable(current.currentStep, newData);
    if (next == null || newData.isComplete) {
      await _emitTerminal(newData, emit);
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

    final recovery = event.isRecoverable ? definition.recoveryFor(current.currentStep, current.collectedData) : null;

    emit(
      FlowFailed<D>(
        reason: event.reason,
        partialData: current.collectedData,
        recoveryStep: recovery,
      ),
    );
  }

  Future<void> _onFlowConfirmed(
    FlowConfirmed event,
    Emitter<FlowState<D>> emit,
  ) async {
    final current = state;
    if (current is! FlowReadyToConfirm<D>) return;
    await _finalize(current.finalData, emit);
  }

  /// Retry after a submission failure. Reuses `partialData` so users don't
  /// re-enter fields. Accepted from [FlowFailed] (post-submission) only —
  /// step-level errors flow through [FlowReset]/[BackRequested] instead.
  Future<void> _onResubmissionRequested(
    FlowResubmissionRequested event,
    Emitter<FlowState<D>> emit,
  ) async {
    if (state is! FlowFailed<D>) return;
    await _finalize(event.data as D, emit);
  }

  void _onFlowReset(FlowReset event, Emitter<FlowState<D>> emit) {
    emit(FlowIdle<D>());
  }

  /// Re-enter [step] to edit its value from the confirm screen. Marks the step
  /// with `returnToConfirm` so completing it hops straight back to the confirm
  /// screen instead of continuing through the remaining steps.
  void _onEditRequested(EditRequested event, Emitter<FlowState<D>> emit) {
    final current = state;
    if (current is! FlowReadyToConfirm<D>) return;
    final step = event.step;
    emit(
      FlowActive<D>(
        currentStep: step,
        collectedData: current.finalData,
        backStack: const [],
        config: definition.configFor(step, current.finalData),
        returnToConfirm: true,
      ),
    );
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
