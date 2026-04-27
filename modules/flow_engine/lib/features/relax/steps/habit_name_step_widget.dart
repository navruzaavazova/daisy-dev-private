import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class HabitNameStepWidget extends StatefulWidget {
  const HabitNameStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<HabitNameStepWidget> createState() => _HabitNameStepWidgetState();
}

class _HabitNameStepWidgetState extends State<HabitNameStepWidget> {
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
