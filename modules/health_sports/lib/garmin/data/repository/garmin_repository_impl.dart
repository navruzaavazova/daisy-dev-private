import 'package:health_sports/health_sports.dart';

class GarminRepositoryImpl implements GarminRepository {
  final GarminRemoteDataSource _remoteDataSource;

  GarminRepositoryImpl({required GarminRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  @override
  Future<GarminUrlModel> garminAuthUrl() async {
    final result = await _remoteDataSource.garminAuthUrl();
    return result.toEntity();
  }

  @override
  Future<GarminModel> garminSync() async{
    final result = await _remoteDataSource.garminSync();
    return result.toEntity();
  }

  @override
  Future<GarminModel> garminUnsync() async{
    final result = await _remoteDataSource.garminUnsync();
    return result.toEntity();
  }
}
