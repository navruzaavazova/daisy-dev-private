import 'package:health_sports/health_sports.dart';

class WhoopRepositoryImpl implements WhoopRepository {
  const WhoopRepositoryImpl({required WhoopRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final WhoopRemoteDataSource _remoteDataSource;

  @override
  Future<WhoopModel> whoopSync() async {
    final result = await _remoteDataSource.whoopSync();

    final data = result;

    if (data == null) return const WhoopModel(detail: '');

    return data.toEntity();
  }

  @override
  Future<WhoopModel> whoopUnsync() async {
    final result = await _remoteDataSource.whoopUnsync();

    final data = result;

    if (data == null) return const WhoopModel(detail: '');

    return data.toEntity();
  }

  @override
  Future<void> whoopDisconnect() => _remoteDataSource.whoopDisconnect();

  @override
  Future<WhoopUrlModel> whoopUrl() async {
    final result = await _remoteDataSource.whoopAuthUrl();
    final data = result;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }
}
