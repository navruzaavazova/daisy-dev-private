import 'package:actions/activities/domain/models/activity_use_case_params.dart';
import 'package:health_sports/health_sports.dart';

class HealthRecordRepositoryImpl implements HealthRecordsRepository {
  const HealthRecordRepositoryImpl(
      {required HealthRecordRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final HealthRecordRemoteDataSource _remoteDataSource;
  @override
  Future<HealthRecordModel> create(
      CreateHealthRecordUseCaseParams params) async {
    final result =
        await _remoteDataSource.createHealthRecord(CreateHealthRecordRequestDto(
      user: params.user,
      activity: params.activity,
      source: params.source,
      value: params.value,
      unit: params.unit,
    ));

    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<void> delete({required IdHealthRecordUseCaseParams params}) async {
    await _remoteDataSource.deleteHealthRecord(id: params.id);
  }

  @override
  Future<HealthRecordModel> edit(
      {required EditHealthRecordUseCaseParams params}) async {
    final result = await _remoteDataSource.editHealthRecord(
      request: EditHealthRecordRequestDto(
        activity: params.activity,
        source: params.source,
        value: params.value,
        unit: params.unit,
      ),
      id: params.id,
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<HealthRecordModel> getInfo(
      {required IdHealthRecordUseCaseParams params}) async {
    final result = await _remoteDataSource.getHealthRecordInfo(id: params.id);
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<List<HealthRecordModel?>> getList(
      {HealthRecordQueryUseCaseParams? query}) async {
    final result =
        await _remoteDataSource.getHealthRecords(HealthRecordQueryDto(
      activityId: query?.activityId,
    ));
    return result.map((e) => e.data?.toEntity()).toList();
  }

  @override
  Future<void> createActivity(ActivityUseCaseParams params) {
    // TODO: implement createActivity
    throw UnimplementedError();
  }
}
