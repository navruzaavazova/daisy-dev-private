import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class VerifyTokenRemoteDataSource {
  const VerifyTokenRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<void> verifyToken(VerifyTokenRequestDto request) async {
    return _apiService.post(
      Endpoints.verifyToken,
      body: request.toJson(),
    );
  }
}
