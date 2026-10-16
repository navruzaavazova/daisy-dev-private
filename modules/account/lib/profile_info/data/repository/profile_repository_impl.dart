import 'package:account/account.dart';
import 'package:network/network.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({
    required ProfileRemoteDataSource remoteDataSource,
    required ProfileLocalDataSource localDataSource,
    required UserSessionSignal userSessionSignal,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _userSessionSignal = userSessionSignal;
  final ProfileRemoteDataSource _remoteDataSource;
  final ProfileLocalDataSource _localDataSource;
  final UserSessionSignal _userSessionSignal;

  @override
  Future<ProfileModel?> editProfile(ProfileModelUseCaseParams params) async {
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
      removeProfilePicture: params.removeProfilePicture,
    );

    if (result == null) throw Exception('No data found');

    await _localDataSource.saveProfile(result);

    return result.toEntity();
  }

  @override
  Future<ProfileModel?> getProfileInfo() async {
    final result = await _remoteDataSource.getProfileInfo();

    if (result == null) throw Exception('No data found');

    await _localDataSource.saveProfile(result);

    final profile = result.toEntity();
    // Анонсируем id текущего пользователя (сигнал сам дедуплицирует повторы).
    // На него завязаны модули, которым нужна идентификация юзера (RevenueCat).
    _userSessionSignal.notify(profile.user);

    return profile;
  }

  @override
  ProfileModel? getCachedProfile() {
    final profile = _localDataSource.getProfile()?.toEntity();
    if (profile?.user != null) {
      _userSessionSignal.notify(profile!.user);
    }
    return profile;
  }
}
