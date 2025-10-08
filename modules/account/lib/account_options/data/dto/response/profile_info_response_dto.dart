import 'package:freezed_annotation/freezed_annotation.dart';
part 'profile_info_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
)
class ProfileInfoResponseDto {
  const ProfileInfoResponseDto({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.authProviders,
    required this.isAppleCalendarEnabled,
    required this.isGoogleCalendarEnabled,
    required this.healthDataProviders,
    this.profilePicture,
  });

  factory ProfileInfoResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileInfoResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileInfoResponseDtoToJson(this);

  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String? profilePicture;
  final bool isAppleCalendarEnabled;
  final bool isGoogleCalendarEnabled;
  final List<String> authProviders;
  final List<String?> healthDataProviders;
}


// Example json
// {
//     "user": 29,
//     "first_name": "navruza",
//     "last_name": "",
//     "email": "navruza.mobile@gmail.com",
//     "profile_picture": null,
//     "date_of_birth": null,
//     "is_apple_calendar_enabled": false,
//     "is_google_calendar_enabled": false,
//     "auth_providers": [
//         "email",
//         "google"
//     ],
//     "health_data_providers": [],
//     "created_at": "2025-09-05T09:22:20.455324Z",
//     "updated_at": "2025-09-05T09:22:49.572033Z"
// }