import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class DateStepWidget extends StatelessWidget {
  const DateStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        TextButton(
          onPressed: () =>
              ctx.onSubmit(today, source: InputSource.keyboard),
          child: const Text('Today'),
        ),
        TextButton(
          onPressed: () =>
              ctx.onSubmit(tomorrow, source: InputSource.keyboard),
          child: const Text('Tomorrow'),
        ),
      ],
    );
  }
}
