import 'package:account/account.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<ProfileDto?> getProfileInfo() async {
    final result = await _apiService.get<ProfileResponse>(
      Endpoints.profileInfo,
      parser: ObjectParser(
        ProfileResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<ProfileDto?> editProfile(ProfileRequestDto request) async {
    final Map<String, dynamic> jsonMap = request.toJson();
    final mapToSend = Map<String, dynamic>.from(jsonMap);

    if (mapToSend.containsKey('profile_picture')) {
      mapToSend.remove('profile_picture');
    }

    final finalFormData = FormData.fromMap(mapToSend);

    if (jsonMap.containsKey('profile_picture') &&
        jsonMap['profile_picture'] != null) {
      final String filePath = jsonMap['profile_picture'];
      finalFormData.files.add(MapEntry(
        'profile_picture',
        await MultipartFile.fromFile(filePath),
      ));
    }

    final result = await _apiService.patchObject<ProfileResponse>(
      Endpoints.profileInfo,
      body: finalFormData,
      parser: ObjectParser(
        ProfileResponse.fromJson,
      ),
    );
    return result.data;
  }
}
