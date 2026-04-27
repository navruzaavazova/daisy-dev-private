import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class EventsRemoteDataSource {
  const EventsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<EventDto?> createEvent(EventRequestDto request) async {
    final result = await _apiService.post<EventResponse>(
      Endpoints.events,
      body: request.toJson(),
      parser: ObjectParser(
        EventResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<EventDto?> getEventInfo({
    required EventId id,
  }) async {
    final result = await _apiService.get<EventResponse>(
      '${Endpoints.events}${id.id}/',
      parser: ObjectParser(
        EventResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<EventDto?> putEvent({
    required EventPatchRequestDto request,
    required EventId id,
  }) async {
    final result = await _apiService.put<EventResponse>(
      '${Endpoints.events}${id.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        EventResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<EventDto?> patchEvent({
    required EventPatchRequestDto request,
    required EventId id,
  }) async {
    final result = await _apiService.patch<EventResponse>(
      '${Endpoints.events}${id.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        EventResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<void> deleteEvent({
    required EventId id,
  }) async {
    _apiService.delete(
      '${Endpoints.events}${id.id}/',
    );
  }

  Future<EventsListDto?> getEventsList(EventsQueryRequestDto query) async {
    final result = await _apiService.get<EventsListResponse>(
      Endpoints.events,
      params: query.toJson(),
      parser: ObjectParser(
        EventsListResponse.fromJson,
      ),
    );
    return result.data;
  }
}
