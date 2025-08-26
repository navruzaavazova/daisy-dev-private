import 'package:freezed_annotation/freezed_annotation.dart';
part 'user_profile_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserProfileDto {
  const UserProfileDto({
    this.profilePicture,
    this.dateOfBirth,
  });

  factory UserProfileDto.fromJson(Map<String, dynamic> json) =>
      _$UserProfileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileDtoToJson(this);

  final String? profilePicture;
  final String? dateOfBirth;
}
