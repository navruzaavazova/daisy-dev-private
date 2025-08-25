import 'package:account/account.dart';

extension ProfileInfoMapper on ProfileInfoResponseDto {
  ProfileInfo toDomain() {
    return ProfileInfo(
      id: id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      profile: profile.toDomain(),
      subscription: subscription?.toDomain(),
      authProviders: authProviders,
    );
  }
}
