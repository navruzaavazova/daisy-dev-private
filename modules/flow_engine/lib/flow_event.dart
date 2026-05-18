sealed class FlowEvent {
  const FlowEvent();
}

final class StepCompleted extends FlowEvent {
  const StepCompleted(this.payload, {this.source = InputSource.keyboard});

  final Object payload;
  final InputSource source;
}

final class BackRequested extends FlowEvent {
  const BackRequested();
}

final class StepSkipped extends FlowEvent {
  const StepSkipped();
}

final class ErrorOccurred extends FlowEvent {
  const ErrorOccurred({required this.reason, this.isRecoverable = true});

  final String reason;
  final bool isRecoverable;
}

final class FlowConfirmed extends FlowEvent {
  const FlowConfirmed();
}

final class FlowReset extends FlowEvent {
  const FlowReset();
}

final class FlowStarted extends FlowEvent {
  const FlowStarted();
}

final class FlowStartedWithData extends FlowEvent {
  const FlowStartedWithData(this.data);

  final Object data;
}

/// Retry hook after a submission failure. Carries the data the user already
/// collected (which the bloc surfaced on [FlowFailed.partialData]) so we
/// don't make them re-type every field.
final class FlowResubmissionRequested extends FlowEvent {
  const FlowResubmissionRequested(this.data);

  final Object data;
}

enum InputSource { voice, keyboard }
