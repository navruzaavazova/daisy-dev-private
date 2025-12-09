// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileRequestDto _$ProfileRequestDtoFromJson(Map<String, dynamic> json) =>
    ProfileRequestDto(
      user: json['user'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      email: json['email'] as String?,
      profilePicture: json['profile_picture'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      isAppleCalendarEnabled: json['is_apple_calendar_enabled'] as bool?,
      isGoogleCalendarEnabled: json['is_google_calendar_enabled'] as bool?,
      timezone: json['timezone'] as String?,
    );

Map<String, dynamic> _$ProfileRequestDtoToJson(ProfileRequestDto instance) =>
    <String, dynamic>{
      'user': instance.user,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'date_of_birth': instance.dateOfBirth,
      'is_apple_calendar_enabled': instance.isAppleCalendarEnabled,
      'is_google_calendar_enabled': instance.isGoogleCalendarEnabled,
      'timezone': instance.timezone,
    };
