import 'package:account/account.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({
    required ProfileRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  final ProfileRemoteDataSource _remoteDataSource;
  @override
  Future<ProfileModel> editProfile(ProfileModelUseCaseParams params) async {
    final result = await _remoteDataSource.editProfile(
      ProfileRequestDto(
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        profilePicture: params.profilePicture,
        dateOfBirth: params.dateOfBirth,
        isAppleCalendarEnabled: params.isAppleCalendarEnabled,
        isGoogleCalendarEnabled: params.isGoogleCalendarEnabled,
        timezone: params.timezone,
      ),
    );

    final data = result.data;

    if (data == null) throw Exception('No data found');

    return ProfileDto.fromJson(data).toEntity();
  }

  @override
  Future<ProfileModel> getProfileInfo() async {
    final result = await _remoteDataSource.getProfileInfo();
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return ProfileDto.fromJson(data).toEntity();
  }
}
