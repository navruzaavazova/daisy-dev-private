import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flutter/material.dart';

class TaskConfirmSheet extends StatelessWidget {
  const TaskConfirmSheet({
    required this.data,
    required this.onConfirm,
    required this.onEdit,
    super.key,
  });

  final TaskData data;
  final VoidCallback onConfirm;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Confirm task'),
        Text('Title: ${data.title ?? '-'}'),
        Text('Due: ${data.dueDate ?? '-'}'),
        Text('Priority: ${data.priority?.name ?? '-'}'),
        TextButton(onPressed: onEdit, child: const Text('Edit')),
        TextButton(onPressed: onConfirm, child: const Text('Confirm')),
      ],
    );
  }
}
