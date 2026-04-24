import 'package:account/account.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class AccountOptionsRemoteDataSource {
  const AccountOptionsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<LogOutDto> logOut(LogOutRequestDto request) async {
    return _apiService.post(
      Endpoints.logOut,
      body: request.toJson(),
      parser: ObjectParser(
        LogOutDto.fromJson,
      ),
    );
  }

  Future<ProfileInfoResponse> profileInfo() async {
    return _apiService.post(
      Endpoints.profileInfo,
      parser: ObjectParser(
        ProfileInfoResponse.fromJson,
      ),
    );
  }
}
