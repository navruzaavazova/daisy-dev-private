
import 'package:account/account.dart';

extension ProfileDtoMapper on UserProfileDto {
  UserProfile toEntity() {
    return UserProfile(
      profilePicture: profilePicture,
      dateOfBirth: dateOfBirth,
    );
  }
}
