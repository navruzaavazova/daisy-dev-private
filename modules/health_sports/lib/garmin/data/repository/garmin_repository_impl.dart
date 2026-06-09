import 'package:health_sports/health_sports.dart';

class GarminRepositoryImpl implements GarminRepository {
  final GarminRemoteDataSource _remoteDataSource;

  GarminRepositoryImpl({required GarminRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  @override
  Future<GarminUrlModel> garminAuthUrl() async {
    final result = await _remoteDataSource.garminAuthUrl();
    final data = result;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<GarminModel> garminSync() async {
    final result = await _remoteDataSource.garminSync();
    final data = result.data;

    if (data == null) return const GarminModel(detail: '');

    return data.toEntity();
  }

  @override
  Future<GarminModel> garminUnsync() async {
    final result = await _remoteDataSource.garminUnsync();
    final data = result.data;

    if (data == null) return const GarminModel(detail: '');

    return data.toEntity();
  }

  @override
  Future<void> garminDisconnect() => _remoteDataSource.garminDisconnect();
}
