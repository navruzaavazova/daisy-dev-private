// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interaction_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InteractionResponse _$InteractionResponseFromJson(Map<String, dynamic> json) =>
    InteractionResponse(
      data: json['data'] == null
          ? null
          : InteractionDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$InteractionResponseToJson(
        InteractionResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
