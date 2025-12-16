import 'package:account/account.dart';

extension GetProfileInfoMapper on ProfileResponseDto {
  ProfileModel toEntity() {
    return ProfileModel(
      user: user,
      firstName: firstName,
      lastName: lastName,
      email: email,
      isAppleCalendarEnabled: isAppleCalendarEnabled,
      isGoogleCalendarEnabled: isGoogleCalendarEnabled,
      timezone: timezone,
      createdAt: createdAt,
      updatedAt: updatedAt,
      profilePicture: profilePicture,
      dateOfBirth: dateOfBirth,
    );
  }
}
