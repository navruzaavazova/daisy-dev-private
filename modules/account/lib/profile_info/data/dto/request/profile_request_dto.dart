import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class ProfileRequestDto {
  const ProfileRequestDto({
    this.user,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
    this.dateOfBirth,
    this.isAppleCalendarEnabled,
    this.isGoogleCalendarEnabled,
    this.timezone,
  });

  final String? user;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? profilePicture;
  final String? dateOfBirth;
  final bool? isAppleCalendarEnabled;
  final bool? isGoogleCalendarEnabled;
  final String? timezone;

  Map<String, dynamic> toJson() => _$ProfileRequestDtoToJson(this);
}
