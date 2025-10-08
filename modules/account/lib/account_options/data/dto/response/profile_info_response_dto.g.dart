// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_info_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileInfoResponseDto _$ProfileInfoResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ProfileInfoResponseDto(
      id: (json['id'] as num).toInt(),
      email: json['email'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      authProviders: (json['auth_providers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      isAppleCalendarEnabled: json['is_apple_calendar_enabled'] as bool,
      isGoogleCalendarEnabled: json['is_google_calendar_enabled'] as bool,
      healthDataProviders: (json['health_data_providers'] as List<dynamic>)
          .map((e) => e as String?)
          .toList(),
      profilePicture: json['profile_picture'] as String?,
    );

Map<String, dynamic> _$ProfileInfoResponseDtoToJson(
        ProfileInfoResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile_picture': instance.profilePicture,
      'is_apple_calendar_enabled': instance.isAppleCalendarEnabled,
      'is_google_calendar_enabled': instance.isGoogleCalendarEnabled,
      'auth_providers': instance.authProviders,
      'health_data_providers': instance.healthDataProviders,
    };
