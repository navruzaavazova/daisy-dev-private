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
      profile: UserProfileDto.fromJson(json['profile'] as Map<String, dynamic>),
      authProviders: (json['auth_providers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      subscription: json['subscription'] == null
          ? null
          : SubscriptionDto.fromJson(
              json['subscription'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileInfoResponseDtoToJson(
        ProfileInfoResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile': instance.profile.toJson(),
      'subscription': instance.subscription?.toJson(),
      'auth_providers': instance.authProviders,
    };
