import 'package:common_base/endpoints.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class GarminRemoteDataSource {
  const GarminRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<GarminUrlResponseDto> garminAuthUrl() async {
    return _apiService.get(
      Endpoints.garminAuthUrl,
      parser: ObjectParser(
        GarminUrlResponseDto.fromJson,
      ),
    );
  }
  Future<GarminResponseDto> garminSync() async {
    return _apiService.post(
      Endpoints.garminSync,
      parser: ObjectParser(
        GarminResponseDto.fromJson,
      ),
    );
  }
  Future<GarminResponseDto> garminUnsync() async {
    return _apiService.post(
      Endpoints.garminUnsync,
      parser: ObjectParser(
        GarminResponseDto.fromJson,
      ),
    );
  }
}
