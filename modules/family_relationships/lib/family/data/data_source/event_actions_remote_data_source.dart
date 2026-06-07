import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

/// Per-event actions that follow the relationships contract:
///  • "complete" — `PATCH /events/{id}/` with `{ "status": "completed" }`.
///  • logging an interaction — `POST /relationships/interactions/`, used to
///    record a meet-up against an attendee when an event is completed.
class EventActionsRemoteDataSource {
  const EventActionsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<void> completeEvent(int id) async {
    await _apiService.patch<dynamic>(
      '${Endpoints.events}$id/',
      body: {'status': 'completed'},
    );
  }

  Future<void> logInteraction({
    required int personId,
    required String interactionType,
    required DateTime occurredAt,
    String? title,
    int? durationMinutes,
  }) async {
    await _apiService.post<dynamic>(
      Endpoints.relationshipInteractions,
      body: {
        'person_id': personId,
        'interaction_type': interactionType,
        'occurred_at': occurredAt.toUtc().toIso8601String(),
        if (title != null && title.isNotEmpty) 'title': title,
        if (durationMinutes != null) 'duration_minutes': durationMinutes,
      },
    );
  }
}
