import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class EventsRemoteDataSource {
  const EventsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<EventResponseDto> createEvent(EventRequestDto request) async {
    return _apiService.post(
      Endpoints.events,
      body: request.toJson(),
      parser: ObjectParser(
        EventResponseDto.fromJson,
      ),
    );
  }

  Future<EventResponseDto> getEventInfo({
    required EventId id,
  }) async {
    return _apiService.get(
      '${Endpoints.events}${id.id}/',
      parser: ObjectParser(
        EventResponseDto.fromJson,
      ),
    );
  }

  Future<EventResponseDto> putEvent({
    required EventPatchRequestDto request,
    required EventId id,
  }) async {
    return _apiService.put(
      '${Endpoints.events}${id.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        EventResponseDto.fromJson,
      ),
    );
  }

  Future<EventResponseDto> patchEvent({
    required EventPatchRequestDto request,
    required EventId id,
  }) async {
    return _apiService.patch(
      '${Endpoints.events}${id.id}/',
      body: request.toJson(),
      parser: ObjectParser(
        EventResponseDto.fromJson,
      ),
    );
  }

  Future<void> deleteEvent({
    required EventId id,
  }) async {
    _apiService.delete(
      '${Endpoints.events}${id.id}/',
    );
  }

  Future<EventsListResponseDto> getEventsList(
      EventsQueryRequestDto query) async {
    return _apiService.get(
      Endpoints.events,
      params: query.toJson(),
      parser: ObjectParser(
        EventsListResponseDto.fromJson,
      ),
    );
  }
}
