import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class SocialAuthRemoteDataSource {
  const SocialAuthRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<UserTokenDto?> signInWithGoogle(
      GoogleAuthRequestDto request) async {
    final result = await _apiService.post<UserTokenResponse>(
      Endpoints.authGoogle,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponse.fromJson),
    );
    return result.data;
  }

  Future<UserTokenDto?> signInWithApple(AppleAuthRequestDto request) async {
    final result = await _apiService.post<UserTokenResponse>(
      Endpoints.authApple,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponse.fromJson),
    );
    return result.data;
  }
}
