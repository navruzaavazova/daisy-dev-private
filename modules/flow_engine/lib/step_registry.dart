import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flutter/widgets.dart';

typedef StepWidgetBuilder = Widget Function(FlowStepContext ctx);

class FlowStepContext {
  const FlowStepContext({
    required this.step,
    required this.data,
    required this.config,
    required this.onSubmit,
    required this.onBack,
    this.onSkip,
    this.voiceTranscripts,
  });

  final FlowStep step;
  final FlowData data;
  final StepConfig config;
  final void Function(Object payload, {InputSource source}) onSubmit;
  final VoidCallback onBack;
  final VoidCallback? onSkip;

  // Broadcast of completed Whisper transcripts coming from the listening
  // shell. Plumbed from the screen so step widgets can react (e.g. fill a
  // TextField live) without having to import the `ai_assistant` cubit and
  // creating a flow_engine → ai_assistant cycle. Null when no voice source
  // is wired (tests, isolated harnesses).
  final Stream<String>? voiceTranscripts;
}

class StepRegistry {
  StepRegistry._();

  static final Map<String, StepWidgetBuilder> _map = {};

  static void register(String stepId, StepWidgetBuilder builder) {
    _map[stepId] = builder;
  }

  static Widget resolve(FlowStepContext ctx) {
    final builder = _map[ctx.step.id];
    assert(
      builder != null,
      '[StepRegistry] No widget registered for step: "${ctx.step.id}". '
      'Call StepRegistry.register("${ctx.step.id}", ...) in main().',
    );
    return builder!(ctx);
  }
}
