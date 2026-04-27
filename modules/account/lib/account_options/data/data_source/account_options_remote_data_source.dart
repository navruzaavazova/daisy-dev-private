import 'package:account/account.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class AccountOptionsRemoteDataSource {
  const AccountOptionsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<LogOutDto?> logOut(LogOutRequestDto request) async {
    final result = await _apiService.post<LogOutResponse>(
      Endpoints.logOut,
      body: request.toJson(),
      parser: ObjectParser(
        LogOutResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<ProfileInfoDto?> profileInfo() async {
    final result = await _apiService.post<ProfileInfoResponse>(
      Endpoints.profileInfo,
      parser: ObjectParser(
        ProfileInfoResponse.fromJson,
      ),
    );
    return result.data;
  }
}
