import 'package:account/account.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<ProfileResponseDto> getProfileInfo(LogOutRequestDto request) async {
    return _apiService.get(
      Endpoints.profileInfo,
      parser: ObjectParser(
        ProfileResponseDto.fromJson,
      ),
    );
  }

  Future<ProfileResponseDto> editProfile(ProfileRequestDto request) async {
    return _apiService.patch(
      Endpoints.profileInfo,
      body: request.toJson(),
      parser: ObjectParser(
        ProfileResponseDto.fromJson,
      ),
    );
  }


}
