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
      if (instance.user case final value?) 'user': value,
      if (instance.firstName case final value?) 'first_name': value,
      if (instance.lastName case final value?) 'last_name': value,
      if (instance.email case final value?) 'email': value,
      if (instance.profilePicture case final value?) 'profile_picture': value,
      if (instance.dateOfBirth case final value?) 'date_of_birth': value,
      if (instance.isAppleCalendarEnabled case final value?)
        'is_apple_calendar_enabled': value,
      if (instance.isGoogleCalendarEnabled case final value?)
        'is_google_calendar_enabled': value,
      if (instance.timezone case final value?) 'timezone': value,
    };
