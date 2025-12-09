import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ProfileResponseDto {
  const ProfileResponseDto({
    required this.user,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.isAppleCalendarEnabled,
    required this.isGoogleCalendarEnabled,
    required this.timezone,
    required this.createdAt,
    required this.updatedAt,
    this.profilePicture,
    this.dateOfBirth,
    this.authProviders,
    this.healthDataProviders,
  });
  factory ProfileResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseDtoFromJson(json);

  final String user;
  final String firstName;
  final String lastName;
  final String email;
  final String? profilePicture;
  final String? dateOfBirth;
  final bool isAppleCalendarEnabled;
  final bool isGoogleCalendarEnabled;
  final List<String>? authProviders;
  final List<String>? healthDataProviders;
  final String timezone;
  final String createdAt;
  final String updatedAt;
}

// {
//   "user": 29,
//   "first_name": "navruza",
//   "last_name": "",
//   "email": "navruza.mobile@gmail.com",
//   "profile_picture": null,
//   "date_of_birth": null,
//   "is_apple_calendar_enabled": true,
//   "is_google_calendar_enabled": true,
//   "auth_providers": [
//     "email",
//     "google"
//   ],
//   "health_data_providers": [
//     "garmin"
//   ],
//   "timezone": "UTC",
//   "created_at": "2025-09-05T09:22:20.455324Z",
//   "updated_at": "2025-12-05T07:33:31.771821Z"
// }
