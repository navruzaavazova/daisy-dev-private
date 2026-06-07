/// A single interaction with a person, shown in the Person Detail timeline.
class PersonInteraction {
  const PersonInteraction({
    required this.id,
    required this.title,
    this.type,
    this.dateTime,
    this.location,
    this.note,
    this.isUpcoming = false,
  });

  final int id;
  final String title;
  final String? type;
  final DateTime? dateTime;
  final String? location;
  final String? note;
  final bool isUpcoming;
}
