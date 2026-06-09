import 'package:common_base/endpoints.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class GarminRemoteDataSource {
  const GarminRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<GarminUrlDto?> garminAuthUrl() async {
    final result = await _apiService.get<GarminUrlResponse>(
      Endpoints.garminAuthUrl,
      parser: ObjectParser(
        GarminUrlResponse.fromJson,
      ),
    );

    return result.data;
  }

  Future<GarminResponse> garminSync() async {
    return _apiService.post(
      Endpoints.garminSync,
      parser: ObjectParser(
        GarminResponse.fromJson,
      ),
    );
  }

  Future<GarminResponse> garminUnsync() async {
    return _apiService.post(
      Endpoints.garminUnsync,
      parser: ObjectParser(
        GarminResponse.fromJson,
      ),
    );
  }

  Future<void> garminDisconnect() async {
    await _apiService.delete<void>(Endpoints.garminDisconnect);
  }
}
