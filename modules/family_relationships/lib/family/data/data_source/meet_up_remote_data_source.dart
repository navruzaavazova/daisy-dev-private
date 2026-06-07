import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

/// Creates meet-up events via `POST /events/`.
///
/// Sends the relationships meet-up contract:
/// `{ title, description, category, source, start_time, end_time, status,
/// related_people }`. Meet-ups are tagged with the family category so they
/// surface in the family dashboard's (category-filtered) Upcoming Events list.
class MeetUpRemoteDataSource {
  const MeetUpRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  /// Family category id. Matches the dashboard's events filter and the
  /// "Add event" entry point.
  static const _familyCategory = 3;

  /// Returns the created event's id (or null if the API omitted it) so the
  /// caller can link it to a mirrored device-calendar entry.
  Future<int?> createMeetUp({
    required String title,
    required String description,
    required DateTime startTime,
    required DateTime endTime,
    required List<int> relatedPeople,
    int category = _familyCategory,
    String source = 'manual',
    String status = 'not_completed',
  }) async {
    final response = await _apiService.post<EventResponse>(
      Endpoints.events,
      body: {
        'title': title,
        'description': description,
        'category': category,
        'source': source,
        'start_time': startTime.toUtc().toIso8601String(),
        'end_time': endTime.toUtc().toIso8601String(),
        'status': status,
        'related_people': relatedPeople,
      },
      parser: ObjectParser(EventResponse.fromJson),
    );
    return response.data?.id;
  }

  /// Edits an existing meet-up (`PATCH /events/{id}/`). Sends only the
  /// form-editable fields, leaving status/source/category untouched.
  Future<void> updateMeetUp({
    required int id,
    required String title,
    required String description,
    required DateTime startTime,
    required DateTime endTime,
    required List<int> relatedPeople,
  }) async {
    await _apiService.patch<dynamic>(
      '${Endpoints.events}$id/',
      body: {
        'title': title,
        'description': description,
        'start_time': startTime.toUtc().toIso8601String(),
        'end_time': endTime.toUtc().toIso8601String(),
        'related_people': relatedPeople,
      },
    );
  }
}
