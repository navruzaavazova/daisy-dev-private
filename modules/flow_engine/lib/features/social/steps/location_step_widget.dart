import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class LocationStepWidget extends StatefulWidget {
  const LocationStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<LocationStepWidget> createState() => _LocationStepWidgetState();
}

class _LocationStepWidgetState extends State<LocationStepWidget> {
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
        if (widget.ctx.onSkip != null)
          TextButton(
            onPressed: widget.ctx.onSkip,
            child: const Text('Skip'),
          ),
      ],
    );
  }
}
