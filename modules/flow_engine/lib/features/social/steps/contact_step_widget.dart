import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class ContactStepWidget extends StatelessWidget {
  const ContactStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  static const _stub = [
    Contact(id: '1', name: 'Amanda'),
    Contact(id: '2', name: 'Bilal'),
    Contact(id: '3', name: 'Carla'),
  ];

  @override
  Widget build(BuildContext context) {
    final prefill = ctx.config.extras['prefillQuery'] as String?;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        if (prefill != null) Text('Prefill: $prefill'),
        for (final c in _stub)
          TextButton(
            onPressed: () => ctx.onSubmit(c, source: InputSource.keyboard),
            child: Text(c.name),
          ),
      ],
    );
  }
}
