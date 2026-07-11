/// One person attached to an event, as returned in `related_people_details`.
typedef Attendee = ({int id, String fullName});

/// Name keys the backend has been observed to use, in preference order.
/// Mirrors the tolerant decoding already done by the family event screens —
/// `related_people_details` is typed `List<dynamic>` and its shape varies.
const _nameKeys = ['full_name', 'name', 'display_name'];

/// Extracts attendees from an event's raw `relatedPeopleDetails`.
///
/// Entries without an `id` are skipped: a name alone cannot be deep-linked, and
/// a highlight the user can't open is worse than no highlight.
List<Attendee> attendeesFrom(List<dynamic>? details) {
  if (details == null) return const [];

  final attendees = <Attendee>[];
  for (final raw in details) {
    if (raw is! Map) continue;

    final id = (raw['id'] as num?)?.toInt();
    if (id == null) continue;

    final fullName = _nameOf(raw);
    if (fullName.isEmpty) continue;

    attendees.add((id: id, fullName: fullName));
  }
  return attendees;
}

String _nameOf(Map<dynamic, dynamic> raw) {
  for (final key in _nameKeys) {
    final value = raw[key];
    if (value is String && value.trim().isNotEmpty) return value.trim();
  }

  return [raw['first_name'], raw['last_name']]
      .whereType<String>()
      .map((part) => part.trim())
      .where((part) => part.isNotEmpty)
      .join(' ');
}

/// The part of a name we're willing to send to a third-party model.
///
/// Contacts are other people, who never consented to their surname reaching
/// OpenAI. The full name stays on-device for the deep-link route title.
String firstNameOf(String fullName) {
  final trimmed = fullName.trim();
  final space = trimmed.indexOf(' ');
  return space == -1 ? trimmed : trimmed.substring(0, space);
}
