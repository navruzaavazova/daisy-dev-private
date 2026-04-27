import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flutter/material.dart';

class RelaxConfirmSheet extends StatelessWidget {
  const RelaxConfirmSheet({
    required this.data,
    required this.onConfirm,
    required this.onEdit,
    super.key,
  });

  final RelaxData data;
  final VoidCallback onConfirm;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Confirm habit'),
        Text('Habit: ${data.habitName ?? '-'}'),
        Text('Date: ${data.date ?? '-'}'),
        Text('From: ${data.timeFrom ?? '-'}'),
        Text('To: ${data.timeTo ?? '-'}'),
        Text('Notes: ${data.notes ?? '-'}'),
        TextButton(onPressed: onEdit, child: const Text('Edit')),
        TextButton(onPressed: onConfirm, child: const Text('Confirm')),
      ],
    );
  }
}
