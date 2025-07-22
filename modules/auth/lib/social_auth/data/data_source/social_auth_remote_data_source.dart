import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class SocialAuthRemoteDataSource {
  const SocialAuthRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<UserTokenResponseDto> signInWithGoogle(
      GoogleAuthRequestDto request) async {
    return _apiService.post(
      Endpoints.authGoogle,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponseDto.fromJson),
    );
  }

  Future<UserTokenResponseDto> signInWithApple(
      AppleAuthRequestDto request) async {
    return _apiService.post(
      Endpoints.authApple,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponseDto.fromJson),
    );
  }
}
