import 'package:actions/actions.dart';

class EventsRepositoryImpl implements EventsRepository {
  const EventsRepositoryImpl({
    required EventsRemoteDataSource eventsRemoteDataSource,
  }) : _eventsRemoteDataSource = eventsRemoteDataSource;

  final EventsRemoteDataSource _eventsRemoteDataSource;

  @override
  Future<EventResponseModel> createEvent(EventUseCaseParams params) async {

    final result = await _eventsRemoteDataSource.createEvent(
      EventRequestDto(
          customEventId: params.customEventId,
          title: params.title,
          description: params.description,
          startTime: params.startTime,
          endTime: params.endTime,
          subCategory: params.subCategory,
          status: params.status,
          source: params.source,
          isSyncedWithGoogleCalendar: params.isSyncedWithGoogleCalendar,
          isSyncedWithAppleCalendar: params.isSyncedWithAppleCalendar,
          relatedPeople: params.relatedPeople),
    );
    if(result == null) throw Exception('No data found');
    return result.onEntity();
  }

  @override
  Future<void> deleteEvent({required EventId params}) async {
    await _eventsRemoteDataSource.deleteEvent(
      id: params,
    );
  }

  @override
  Future<EventResponseModel> getEventInfo({required EventId id}) async {
    final result = await _eventsRemoteDataSource.getEventInfo(id: id);
    if(result == null) throw Exception('No data found');
    return result.onEntity();
  }

  @override
  Future<EventsListResponseModel> getEventsList({
    EventQueryUseCaseParams? query,
  }) async {
    final result =
        await _eventsRemoteDataSource.getEventsList(EventsQueryRequestDto(
      q: query?.q,
      startDateTo: query?.startDateTo,
      ordering: query?.ordering,
      startDateFrom: query?.startDateFrom,
      endDateTo: query?.endDateTo,
      endDateFrom: query?.endDateFrom,
      category: query?.category,
      subCategory: query?.subCategory,
      status: query?.status,
      source: query?.source,
      isVoiceAdded: query?.isVoiceAdded,
      isSyncedWithGoogleCalendar: query?.isSyncedWithGoogleCalendar,
      isSyncedWithAppleCalendar: query?.isSyncedWithAppleCalendar,
      page: query?.page,
      pageSize: query?.pageSize,
    ));
    final data = result;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<EventResponseModel> patchEvent(
      {required PatchEventUseCasParams params, required EventId id}) async {
    final result = await _eventsRemoteDataSource.patchEvent(
      request: EventPatchRequestDto(
        title: params.title,
        description: params.description,
        startTime: params.startTime,
        endTime: params.endTime,
        source: params.source,
        subCategory: params.subCategory,
        status: params.status,
        isSyncedWithGoogleCalendar: params.isSyncedWithGoogleCalendar,
        isSyncedWithAppleCalendar: params.isSyncedWithAppleCalendar,
        relatedPeople: params.relatedPeople,
      ),
      id: id,
    );
    if(result == null) throw Exception('No data found');
    return result.onEntity();
  }

  @override
  Future<EventResponseModel> putEvent(
      {required PatchEventUseCasParams params, required EventId id}) async {
    final result = await _eventsRemoteDataSource.putEvent(
      request: EventPatchRequestDto(
        customEventId: params.customEventId,
        title: params.title,
        source: params.source,
        description: params.description,
        startTime: params.startTime,
        endTime: params.endTime,
        subCategory: params.subCategory,
        status: params.status,
        isSyncedWithGoogleCalendar: params.isSyncedWithGoogleCalendar,
        isSyncedWithAppleCalendar: params.isSyncedWithAppleCalendar,
        relatedPeople: params.relatedPeople,
      ),
      id: id,
    );
    if(result == null) throw Exception('No data found');
    return result.onEntity();
  }
}
