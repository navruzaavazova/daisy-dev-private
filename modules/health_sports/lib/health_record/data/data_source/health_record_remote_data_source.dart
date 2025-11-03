import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class HealthRecordRemoteDataSource {
  const HealthRecordRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<HealthRecordResponseDto> createHealthRecord(CreateHealthRecordRequestDto request) async {
    return _apiService.post(
      Endpoints.healthRecords,
      body: request.toJson(),
      parser: ObjectParser(
        HealthRecordResponseDto.fromJson,
      ),
    );
  }

  Future<HealthRecordResponseDto> getHealthRecordInfo({
    required int id,
  }) async {
    return _apiService.get(
      '${Endpoints.healthRecords}$id/',
      parser: ObjectParser(
        HealthRecordResponseDto.fromJson,
      ),
    );
  }

  Future<HealthRecordResponseDto> editHealthRecord({
    required EditHealthRecordRequestDto request,
    required int id,
  }) async {
    return _apiService.patch(
      '${Endpoints.healthRecords}$id/',
      body: request.toJson(),
      parser: ObjectParser(
        HealthRecordResponseDto.fromJson,
      ),
    );
  }


  Future<void> deleteHealthRecord({
    required int id,
  }) async {
    _apiService.delete(
      '${Endpoints.healthRecords}$id/',
    );
  }

  Future<List<HealthRecordResponseDto>> getHealthRecords(
      HealthRecordQueryDto query) async {
    return _apiService.get(
      Endpoints.healthRecords,
      params: query.toJson(),
      parser: ListParser(
        HealthRecordResponseDto.fromJson,
      ),
    );
  }
}
