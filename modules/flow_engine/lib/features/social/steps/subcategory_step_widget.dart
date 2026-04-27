import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class SubcategoryStepWidget extends StatelessWidget {
  const SubcategoryStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  static const _options = ['family', 'parents', 'friends', 'relatives'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(ctx.config.question),
        for (final id in _options)
          TextButton(
            onPressed: () => ctx.onSubmit(id, source: InputSource.keyboard),
            child: Text(id),
          ),
      ],
    );
  }
}
