import 'package:common_base/endpoints.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

class WhoopRemoteDataSource {
  const WhoopRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<WhoopUrlResponseDto> whoopAuthUrl() async {
    return _apiService.get(
      Endpoints.whoopAuthUrl,
      parser: ObjectParser(
        WhoopUrlResponseDto.fromJson,
      ),
    );
  }
  Future<WhoopResponseDto> whoopSync() async {
    return _apiService.get(
      Endpoints.whoopSync,
      parser: ObjectParser(
        WhoopResponseDto.fromJson,
      ),
    );
  }
  Future<WhoopResponseDto> whoopUnsync() async {
    return _apiService.get(
      Endpoints.whoopUnsync,
      parser: ObjectParser(
        WhoopResponseDto.fromJson,
      ),
    );
  }
}
