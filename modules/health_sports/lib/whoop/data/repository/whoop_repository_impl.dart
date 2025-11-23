import 'package:health_sports/health_sports.dart';

class WhoopRepositoryImpl implements WhoopRepository {
  const WhoopRepositoryImpl({required WhoopRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final WhoopRemoteDataSource _remoteDataSource;

  @override
  Future<WhoopModel> whoopSync() async {
    final result = await _remoteDataSource.whoopSync();

    return result.toEntity();
  }

  @override
  Future<WhoopModel> whoopUnsync() async {
    final result = await _remoteDataSource.whoopUnsync();

    return result.toEntity();

  }

  @override
  Future<WhoopUrlModel> whoopUrl() async {
    final result = await _remoteDataSource.whoopAuthUrl();
    return result.toEntity();
  }
}
