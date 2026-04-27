import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class TimeStepWidget extends StatelessWidget {
  const TimeStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  static const _samples = [
    TimeOfDay(hour: 9, minute: 0),
    TimeOfDay(hour: 12, minute: 0),
    TimeOfDay(hour: 18, minute: 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        for (final t in _samples)
          TextButton(
            onPressed: () => ctx.onSubmit(t, source: InputSource.keyboard),
            child: Text('${t.hour.toString().padLeft(2, '0')}:'
                '${t.minute.toString().padLeft(2, '0')}'),
          ),
      ],
    );
  }
}
