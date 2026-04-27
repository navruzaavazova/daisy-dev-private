import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart';

class TimeRangeStepWidget extends StatelessWidget {
  const TimeRangeStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  static const _samples = [
    (
      label: '09:00 → 10:00',
      from: TimeOfDay(hour: 9, minute: 0),
      to: TimeOfDay(hour: 10, minute: 0)
    ),
    (
      label: '18:00 → 19:00',
      from: TimeOfDay(hour: 18, minute: 0),
      to: TimeOfDay(hour: 19, minute: 0)
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        for (final s in _samples)
          TextButton(
            onPressed: () => ctx.onSubmit(
              TimeRange(from: s.from, to: s.to),
              source: InputSource.keyboard,
            ),
            child: Text(s.label),
          ),
      ],
    );
  }
}
