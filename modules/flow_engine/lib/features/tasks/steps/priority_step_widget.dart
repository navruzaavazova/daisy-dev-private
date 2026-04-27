import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class PriorityStepWidget extends StatelessWidget {
  const PriorityStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        for (final p in TaskPriority.values)
          TextButton(
            onPressed: () => ctx.onSubmit(p, source: InputSource.keyboard),
            child: Text(p.name),
          ),
        if (ctx.onSkip != null)
          TextButton(onPressed: ctx.onSkip, child: const Text('Skip')),
      ],
    );
  }
}
