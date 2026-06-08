import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:network/network.dart';

/// Persists a completed social meet-up to the events API.
///
/// Mirrors the family "Plan Meet-up" create contract — `POST /api/v1/events/`
/// with `category: 3` — so meet-ups created from the AI assistant land in the
/// same place as ones planned from the family screen. Lives in the social
/// feature folder; wired via `CategoryRegistry` in `flow_engine_bootstrap.dart`.
class MeetingFlowSubmitter implements FlowSubmitter<MeetingData> {
  const MeetingFlowSubmitter({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  // Meet-ups default to a one-hour block, matching the Plan Meet-up screen.
  static const _defaultDuration = Duration(hours: 1);

  @override
  Future<MeetingData> submit(MeetingData data) async {
    final date = data.scheduledDate;
    final time = data.scheduledTime;
    if (date == null || time == null) {
      throw StateError('Meet-up is missing a date or time.');
    }

    final start = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    final end = start.add(_defaultDuration);

    // Attendees — each contact id is the selected group member's person id.
    final relatedPeople = data.contacts
        .map((c) => int.tryParse(c.id))
        .whereType<int>()
        .toList();

    await _apiService.post<Map<String, dynamic>>(
      Endpoints.events,
      body: {
        'title': data.title,
        'description': data.notes ?? '',
        'category': 3,
        'source': 'manual',
        'start_time': start.toUtc().toIso8601String(),
        'end_time': end.toUtc().toIso8601String(),
        'status': 'not_completed',
        'related_people': relatedPeople,
      },
      parser: ObjectParser<Map<String, dynamic>>((data) => data),
    );

    return data;
  }
}
