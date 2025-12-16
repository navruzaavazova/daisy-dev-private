// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileResponseDto _$ProfileResponseDtoFromJson(Map<String, dynamic> json) =>
    ProfileResponseDto(
      user: (json['user'] as num?)?.toInt(),
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      isAppleCalendarEnabled: json['is_apple_calendar_enabled'] as bool,
      isGoogleCalendarEnabled: json['is_google_calendar_enabled'] as bool,
      timezone: json['timezone'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      profilePicture: json['profile_picture'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      authProviders: (json['auth_providers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      healthDataProviders: (json['health_data_providers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ProfileResponseDtoToJson(ProfileResponseDto instance) =>
    <String, dynamic>{
      'user': instance.user,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'date_of_birth': instance.dateOfBirth,
      'is_apple_calendar_enabled': instance.isAppleCalendarEnabled,
      'is_google_calendar_enabled': instance.isGoogleCalendarEnabled,
      'auth_providers': instance.authProviders,
      'health_data_providers': instance.healthDataProviders,
      'timezone': instance.timezone,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
