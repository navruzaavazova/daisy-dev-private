import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class SignUpRemoteDataSource {
  const SignUpRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SignUpResponseDto> signUp(SignUpRequestDto request) async {
    return _apiService.post(
      Endpoints.signUp,
      body: request.toJson(),
      parser: ObjectParser(
        SignUpResponseDto.fromJson,
      ),
    );
  }
}
