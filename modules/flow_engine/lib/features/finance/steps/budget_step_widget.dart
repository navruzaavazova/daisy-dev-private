import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class BudgetStepWidget extends StatefulWidget {
  const BudgetStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<BudgetStepWidget> createState() => _BudgetStepWidgetState();
}

class _BudgetStepWidgetState extends State<BudgetStepWidget>
    with StepSubmitBinding<BudgetStepWidget> {
  final _controller = TextEditingController();

  double? get _value =>
      double.tryParse(_controller.text.replaceAll(',', '.'));

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  bool get canStepSubmit => _value != null;

  @override
  void submitStep() {
    final value = _value;
    if (value == null) return;
    widget.ctx.onSubmit(value, source: InputSource.keyboard);
  }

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
    // Confirm is the host's shared bottom-bar button (via StepSubmitBinding),
    // enabled once the input parses to a number.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.ctx.config.question),
        TextField(
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
      ],
    );
  }
}
