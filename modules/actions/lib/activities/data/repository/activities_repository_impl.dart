import 'package:actions/actions.dart';

class ActivitiesRepositoryImpl implements ActivitiesRepository {
  ActivitiesRepositoryImpl(
      {required ActivitiesRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final ActivitiesRemoteDataSource _remoteDataSource;
  @override
  Future<ActivityResponseModel> createActivity(
      ActivityUseCaseParams params) async {
    final result = await _remoteDataSource.createActivity(
      ActivityRequestDto(
          customActivityId: params.customActivityId,
          event: params.event,
          title: params.title,
          source: params.source,
          startTime: params.startTime,
          endTime: params.endTime,
          subCategory: params.subCategory,
          status: params.status),
    );

    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<void> delete({required ActivityId id}) async {
    await _remoteDataSource.deleteActivity(
      activityId: id,
    );
  }

  @override
  Future<ActivityResponseModel> info({required ActivityId id}) async {
    final result = await _remoteDataSource.getActivityInfo(
      activityId: id,
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<ActivityResponseModel> edit(
      {required PatchActivityUseCaseParams params,
      required ActivityId id}) async {
    final result = await _remoteDataSource.patchActivity(
      request: PatchActivityDto(
          customActivityId: params.customActivityId,
          event: params.eventId,
          title: params.title,
          startTime: params.startTime,
          endTime: params.endTime,
          subCategory: params.subCategory,
          status: params.status),
      activityId: id,
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<ActivityListModel> getActivities(ActivitiesQueryModel query) async {
    final result =
        await _remoteDataSource.getActivitiesList(ActivityQueryRequestDto(
      category: query.category,
      subCategory: query.subCategory,
      status: query.status,
      startDateTo: query.startDateTo,
      startDateFrom: query.startDateFrom,
      endToDate: query.endToDate,
      endDateFrom: query.endDateFrom,
      isVoiceAdded: query.isVoiceAdded,
      ordering: query.ordering,
      page: query.page,
      pageSize: query.pageSize,
      q: query.q,
      includeHealthRecords: query.includeHealthRecords,
    ));
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<ActivityResponseModel> put(
      {required PatchActivityUseCaseParams params,
      required ActivityId id}) async {
    final result = await _remoteDataSource.putActivity(
      request: PatchActivityDto(
          customActivityId: params.customActivityId,
          event: params.eventId,
          title: params.title,
          startTime: params.startTime,
          endTime: params.endTime,
          subCategory: params.subCategory,
          status: params.status),
      activityId: id,
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }
}
