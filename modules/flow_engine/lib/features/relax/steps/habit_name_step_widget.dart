import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class HabitNameStepWidget extends StatefulWidget {
  const HabitNameStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<HabitNameStepWidget> createState() => _HabitNameStepWidgetState();
}

class _HabitNameStepWidgetState extends State<HabitNameStepWidget>
    with StepSubmitBinding<HabitNameStepWidget> {
  final _controller = TextEditingController();

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  bool get canStepSubmit => _controller.text.trim().isNotEmpty;

  @override
  void submitStep() =>
      widget.ctx.onSubmit(_controller.text, source: InputSource.keyboard);

  @override
  void initState() {
    super.initState();
    _controller.addListener(syncStepSubmit);
    initStepSubmit();
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Confirm is the host's shared bottom-bar button (via StepSubmitBinding).
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.ctx.config.question),
        TextField(controller: _controller),
      ],
    );
  }
}
