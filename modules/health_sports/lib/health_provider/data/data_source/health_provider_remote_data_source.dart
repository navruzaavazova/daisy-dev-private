import 'package:common_base/endpoints.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class HealthProviderRemoteDataSource {
  const HealthProviderRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<List<HealthProviderDto>?> getHealthProviders() async {
    final result = await _apiService.get<HealthProviderResponse>(
      Endpoints.healthProvider,
      parser: ObjectParser(
        HealthProviderResponse.fromJson,
      ),
    );

    return result.data;
  }

  Future<void> patchHealthProvider({
    required int id,
    required PatchHealthProviderRequestDto request,
  }) async {
    await _apiService.patch<void>(
      '${Endpoints.healthProvider}$id/',
      body: request.toJson(),
    );
  }
}
