import 'package:family_relationships/family/domain/models/meet_up_suggestion.dart';

/// Immutable form payload for planning a meet-up. Built up by the UI and
/// handed to the bloc on submit; the data layer will map this to the request
/// DTO once the API is wired.
class PlanMeetUpParams {
  const PlanMeetUpParams({
    required this.date,
    required this.time,
    required this.location,
    required this.notes,
    this.suggestion,
    this.contactIds = const [],
  });

  final DateTime date;
  final String time;
  final String location;
  final String notes;
  final MeetUpSuggestion? suggestion;
  final List<int> contactIds;
}
