import 'package:common_base/endpoints.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class HealthProviderRemoteDataSource {
  const HealthProviderRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<List<HealthProviderResponseDto>> getHealthProviders() async {
    return _apiService.get(
      Endpoints.healthProvider,
      parser: ListParser(
        HealthProviderResponseDto.fromJson,
      )
    );
  }

}
