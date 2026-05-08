import 'package:flow_engine/features/social/contacts_stub.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class ContactStepWidget extends StatelessWidget {
  const ContactStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  Widget build(BuildContext context) {
    final prefill = ctx.config.extras['prefillQuery'] as String?;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        if (prefill != null) Text('Heard: $prefill'),
        for (final c in kStubContacts)
          TextButton(
            onPressed: () => ctx.onSubmit(c, source: InputSource.keyboard),
            child: Text(c.name),
          ),
      ],
    );
  }
}
