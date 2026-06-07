import 'package:common_base/endpoints.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class WhoopRemoteDataSource {
  const WhoopRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<WhoopUrlDto?> whoopAuthUrl() async {
    final result = await _apiService.get<WhoopUrlResponse>(
      Endpoints.whoopAuthUrl,
      parser: ObjectParser(
        WhoopUrlResponse.fromJson,
      ),
    );

    return result.data;
  }

  Future<WhoopDto?> whoopSync() async {
    final result = await _apiService.get<WhoopResponse>(
      Endpoints.whoopSync,
      parser: ObjectParser(
        WhoopResponse.fromJson,
      ),
    );

    return result.data;
  }

  Future<WhoopDto?> whoopUnsync() async {
    final result = await _apiService.get<WhoopResponse>(
      Endpoints.whoopUnsync,
      parser: ObjectParser(
        WhoopResponse.fromJson,
      ),
    );

    return result.data;
  }

  Future<void> whoopDisconnect() async {
    await _apiService.delete<void>(Endpoints.whoopDisconnect);
  }
}
