// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_tokens_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserTokensResponse _$UserTokensResponseFromJson(Map<String, dynamic> json) =>
    UserTokensResponse(
      data: json['data'] == null
          ? null
          : UserTokensDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$UserTokensResponseToJson(UserTokensResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
