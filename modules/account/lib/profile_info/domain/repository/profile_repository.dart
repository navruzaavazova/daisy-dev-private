import 'package:account/account.dart';

abstract interface class ProfileRepository {
  Future<ProfileModel?> getProfileInfo();
  Future<ProfileModel?> editProfile(ProfileModelUseCaseParams params);

  /// Last profile persisted locally (name + photo url), for instant display
  /// without waiting for the network. Returns null if nothing cached yet.
  ProfileModel? getCachedProfile();
}
