import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:network/network.dart';

sealed class FlowState<D extends FlowData> {
  const FlowState();
}

final class FlowIdle<D extends FlowData> extends FlowState<D> {
  const FlowIdle();
}

final class FlowActive<D extends FlowData> extends FlowState<D> {
  const FlowActive({
    required this.currentStep,
    required this.collectedData,
    required this.backStack,
    required this.config,
    this.isProcessing = false,
    this.returnToConfirm = false,
  });

  final FlowStep currentStep;
  final D collectedData;
  final List<FlowStep> backStack;
  final StepConfig config;
  final bool isProcessing;

  /// True when this step was entered by tapping a field on the confirm screen.
  /// Completing (or backing out of) the step returns straight to
  /// [FlowReadyToConfirm] instead of advancing through the remaining steps.
  final bool returnToConfirm;

  FlowActive<D> copyWith({
    FlowStep? currentStep,
    D? collectedData,
    List<FlowStep>? backStack,
    StepConfig? config,
    bool? isProcessing,
    bool? returnToConfirm,
  }) =>
      FlowActive<D>(
        currentStep: currentStep ?? this.currentStep,
        collectedData: collectedData ?? this.collectedData,
        backStack: backStack ?? this.backStack,
        config: config ?? this.config,
        isProcessing: isProcessing ?? this.isProcessing,
        returnToConfirm: returnToConfirm ?? this.returnToConfirm,
      );
}

final class FlowReadyToConfirm<D extends FlowData> extends FlowState<D> {
  const FlowReadyToConfirm(this.finalData);

  final D finalData;
}

/// Terminal-but-not-yet state: collection is done, the submitter is shipping
/// the data to the backend. The host should show a non-blocking loading hint
/// (and disable further edits) until either [FlowComplete] or [FlowFailed]
/// follows. Flows with no registered submitter skip this state entirely.
final class FlowSubmitting<D extends FlowData> extends FlowState<D> {
  const FlowSubmitting(this.data);

  final D data;
}

final class FlowComplete<D extends FlowData> extends FlowState<D> {
  const FlowComplete(this.finalData);

  final D finalData;
}

final class FlowFailed<D extends FlowData> extends FlowState<D> {
  const FlowFailed({
    required this.reason,
    required this.partialData,
    this.recoveryStep,
    this.failure,
  });

  /// Human-readable reason. For validation errors this is meaningful copy; for
  /// caught exceptions it is `e.toString()`. Prefer [failure] for rendering.
  final String reason;

  /// The typed failure when the error came from a [Failure] (e.g. a network
  /// call), enabling localized, on-brand rendering via `FailureView`. Null for
  /// step-level validation errors that only carry [reason].
  final Failure? failure;

  final FlowStep? recoveryStep;
  final D partialData;

  bool get isRecoverable => recoveryStep != null;
}
