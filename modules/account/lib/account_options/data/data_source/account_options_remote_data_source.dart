import 'package:account/account.dart';
import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class AccountOptionsRemoteDataSource {
  const AccountOptionsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<LogOutResponseDto> logOut(LogOutRequestDto request) async {
    return _apiService.post(
      Endpoints.logOut,
      body: request.toJson(),
      parser: ObjectParser(
        LogOutResponseDto.fromJson,
      ),
    );
  }
}
