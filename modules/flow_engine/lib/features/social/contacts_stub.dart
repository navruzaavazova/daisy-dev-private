import 'package:flow_engine/features/social/meeting_flow_data.dart';

const kStubContacts = [
  Contact(id: '1', name: 'Amanda'),
  Contact(id: '2', name: 'Bilal'),
  Contact(id: '3', name: 'Carla'),
];

Contact? findContactMatch(String? query) {
  if (query == null) return null;
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return null;
  for (final c in kStubContacts) {
    if (c.name.toLowerCase() == q) return c;
  }
  for (final c in kStubContacts) {
    final name = c.name.toLowerCase();
    if (q.contains(name) || name.contains(q)) return c;
  }
  return null;
}
