import 'package:account/account.dart';

abstract interface class ProfileRepository {
  Future<ProfileModel?> getProfileInfo();
  Future<ProfileModel?> editProfile(ProfileModelUseCaseParams params);
}
