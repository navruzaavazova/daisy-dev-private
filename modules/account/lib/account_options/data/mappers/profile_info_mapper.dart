import 'package:account/account.dart';

extension ProfileInfoMapper on ProfileInfoDto {
  ProfileInfo toEntity() {
    return ProfileInfo(
      id: id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      isAppleCalendarEnabled: isAppleCalendarEnabled,
      isGoogleCalendarEnabled: isGoogleCalendarEnabled,
      authProviders: authProviders,
      healthDataProviders: healthDataProviders,
      profilePicture: profilePicture,
      dateOfBirth: dateOfBirth,
      timezone: timezone,
    );
  }
}
