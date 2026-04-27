import 'package:health_sports/health_sports.dart';

class HealthProviderRepositoryImpl implements HealthProviderRepository {
  final HealthProviderRemoteDataSource _remoteDataSource;

  const HealthProviderRepositoryImpl(
      {required HealthProviderRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  @override
  Future<List<HealthProviderModel>> getHealthProviders() async {
    final result = await _remoteDataSource.getHealthProviders();

    if (result == null) throw Exception('No data found');

    return result.map((e) => e.toEntity()).toList();
    ;
  }
}
