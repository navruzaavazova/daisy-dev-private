import 'package:account/account.dart';

abstract interface class AccountOptionsRepository {
  Future<void> logOut();

  Future<ProfileInfo?> getRemoteProfileInfo();

  ProfileInfo? getLocalProfileInfo();
}
