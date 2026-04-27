import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class GoalStepWidget extends StatefulWidget {
  const GoalStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<GoalStepWidget> createState() => _GoalStepWidgetState();
}

class _GoalStepWidgetState extends State<GoalStepWidget> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.ctx.config.question),
        TextField(controller: _controller),
        TextButton(
          onPressed: () => widget.ctx.onSubmit(
            _controller.text,
            source: InputSource.keyboard,
          ),
          child: Text(widget.ctx.config.ctaLabel),
        ),
      ],
    );
  }
}
