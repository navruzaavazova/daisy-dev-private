// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_auth_user_token_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialAuthUserTokenResponse _$SocialAuthUserTokenResponseFromJson(
        Map<String, dynamic> json) =>
    SocialAuthUserTokenResponse(
      data: json['data'] == null
          ? null
          : SocialAuthUserTokenDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SocialAuthUserTokenResponseToJson(
        SocialAuthUserTokenResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
