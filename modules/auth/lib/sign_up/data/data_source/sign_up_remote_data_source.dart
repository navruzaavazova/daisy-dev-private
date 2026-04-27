import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class SignUpRemoteDataSource {
  const SignUpRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SignUpDto?> signUp(SignUpRequestDto request) async {
    final result = await _apiService.post<SignUpResponse>(
      Endpoints.signUp,
      body: request.toJson(),
      parser: ObjectParser(
        SignUpResponse.fromJson,
      ),
    );
    return result.data;
  }
}
