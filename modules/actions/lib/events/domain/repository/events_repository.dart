import 'package:actions/actions.dart';

abstract interface class EventsRepository {
  Future<EventResponseModel> createEvent(EventUseCaseParams params);
  Future<EventResponseModel> getEventInfo({required EventId id});
  Future<EventResponseModel> putEvent({
    required PatchEventUseCasParams params,
    required EventId id,
  });
  Future<EventResponseModel> patchEvent({
    required PatchEventUseCasParams params,
    required EventId id,
  });
  Future<EventsListResponseModel> getEventsList(
      {EventQueryUseCaseParams? query});
  Future<void> deleteEvent({required EventId params});

}
