import 'package:account/account.dart';

extension ProfileInfoMapper on ProfileInfoResponseDto {
  ProfileInfo toEntity() {
    return ProfileInfo(
      id: id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      profile: profile.toEntity(),
      subscription: subscription?.toEntity(),
      authProviders: authProviders,
    );
  }
}
