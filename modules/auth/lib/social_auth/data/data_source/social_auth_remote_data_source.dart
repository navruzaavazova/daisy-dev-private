import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class SocialAuthRemoteDataSource {
  const SocialAuthRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<UserTokenResponse> signInWithGoogle(
      GoogleAuthRequestDto request) async {
    return _apiService.post(
      Endpoints.authGoogle,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponse.fromJson),
    );
  }

  Future<UserTokenResponse> signInWithApple(AppleAuthRequestDto request) async {
    return _apiService.post(
      Endpoints.authApple,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponse.fromJson),
    );
  }
}
