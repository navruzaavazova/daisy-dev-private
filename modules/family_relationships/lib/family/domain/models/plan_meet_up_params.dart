/// Immutable form payload for planning (or editing) a meet-up. Built by the UI
/// and handed to the bloc on submit; the data layer maps it to the `POST` body
/// when [eventId] is null, or the `PATCH /events/{id}/` body when it's set.
class PlanMeetUpParams {
  const PlanMeetUpParams({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    this.relatedPeople = const [],
    this.eventId,
  });

  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;

  /// Person ids of the attendees.
  final List<int> relatedPeople;

  /// When set, the submit edits this existing event instead of creating one.
  final int? eventId;
}
