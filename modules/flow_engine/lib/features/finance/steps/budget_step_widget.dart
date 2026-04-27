import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class BudgetStepWidget extends StatefulWidget {
  const BudgetStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<BudgetStepWidget> createState() => _BudgetStepWidgetState();
}

class _BudgetStepWidgetState extends State<BudgetStepWidget> {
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
        TextField(
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        TextButton(
          onPressed: () {
            final value = double.tryParse(
              _controller.text.replaceAll(',', '.'),
            );
            if (value == null) return;
            widget.ctx.onSubmit(value, source: InputSource.keyboard);
          },
          child: Text(widget.ctx.config.ctaLabel),
        ),
      ],
    );
  }
}
