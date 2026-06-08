import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flutter/material.dart';

class ConfirmationSheet extends StatelessWidget {
  const ConfirmationSheet({
    required this.data,
    required this.onConfirm,
    required this.onEdit,
    super.key,
  });

  final MeetingData data;
  final VoidCallback onConfirm;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('Confirm meeting'),
        Text('Subcategory: ${data.subcategory ?? '-'}'),
        Text(
          'Contacts: '
          '${data.contacts.isEmpty ? '-' : data.contacts.map((c) => c.name).join(', ')}',
        ),
        Text('Date: ${data.scheduledDate ?? '-'}'),
        Text('Time: ${data.scheduledTime ?? '-'}'),
        Text('Location: ${data.location ?? '-'}'),
        Text('Notes: ${data.notes ?? '-'}'),
        TextButton(onPressed: onEdit, child: const Text('Edit')),
        TextButton(onPressed: onConfirm, child: const Text('Confirm')),
      ],
    );
  }
}
