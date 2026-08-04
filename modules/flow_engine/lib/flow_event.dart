import 'package:flow_engine/flow_step.dart';

sealed class FlowEvent {
  const FlowEvent();
}

/// Jump back to a specific [step] to edit its value from the confirm screen.
/// The flow re-enters that step and returns to the confirm screen once the
/// user re-submits it (see `FlowActive.returnToConfirm`).
final class EditRequested extends FlowEvent {
  const EditRequested(this.step);

  final FlowStep step;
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

/// Кладёт распознанные голосом поля в собранные данные, **не** меняя шаг.
///
/// Отличие от [FlowStartedWithData]: тот перезапускает флоу и сразу
/// перебрасывает на первый незаполненный шаг. Здесь пользователь остаётся, где
/// был, видит, что распозналось, и переходит дальше сам — прыжок делает уже
/// [FlowStartedWithData] по его нажатию.
final class FlowDataSeeded extends FlowEvent {
  const FlowDataSeeded(this.data);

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
