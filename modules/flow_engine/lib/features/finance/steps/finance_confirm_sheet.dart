import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flutter/material.dart';

class FinanceConfirmSheet extends StatelessWidget {
  const FinanceConfirmSheet({
    required this.data,
    required this.onConfirm,
    required this.onEdit,
    super.key,
  });

  final FinanceData data;
  final VoidCallback onConfirm;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Confirm finance entry'),
        Text('Goal: ${data.goal ?? '-'}'),
        Text('Budget: ${data.budget ?? '-'}'),
        Text('Notes: ${data.notes ?? '-'}'),
        TextButton(onPressed: onEdit, child: const Text('Edit')),
        TextButton(onPressed: onConfirm, child: const Text('Confirm')),
      ],
    );
  }
}
