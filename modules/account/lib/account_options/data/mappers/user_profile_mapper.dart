
import 'package:account/account.dart';

extension ProfileDtoMapper on ProfileDto {
  UserProfile toDomain() {
    return UserProfile(
      profilePicture: profilePicture,
      dateOfBirth: dateOfBirth,
    );
  }
}
