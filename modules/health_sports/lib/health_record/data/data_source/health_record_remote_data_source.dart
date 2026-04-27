import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class HealthRecordRemoteDataSource {
  const HealthRecordRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<HealthRecordDto?> createHealthRecord(
      CreateHealthRecordRequestDto request) async {
    final result = await _apiService.post<HealthRecordResponse>(
      Endpoints.healthRecords,
      body: request.toJson(),
      parser: ObjectParser(
        HealthRecordResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<HealthRecordDto?> getHealthRecordInfo({
    required int id,
  }) async {
    final result = await _apiService.get<HealthRecordResponse>(
      '${Endpoints.healthRecords}$id/',
      parser: ObjectParser(
        HealthRecordResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<HealthRecordDto?> editHealthRecord({
    required EditHealthRecordRequestDto request,
    required int id,
  }) async {
    final result = await _apiService.patch<HealthRecordResponse>(
      '${Endpoints.healthRecords}$id/',
      body: request.toJson(),
      parser: ObjectParser(
        HealthRecordResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<void> deleteHealthRecord({
    required int id,
  }) async {
    _apiService.delete(
      '${Endpoints.healthRecords}$id/',
    );
  }

  Future<List<HealthRecordDto>?> getHealthRecords(
      HealthRecordQueryDto query) async {
    final result = await _apiService.get<HealthRecordListResponse>(
      Endpoints.healthRecords,
      params: query.toJson(),
      parser: ObjectParser(
        HealthRecordListResponse.fromJson,
      ),
    );
    return result.data;
  }
}
