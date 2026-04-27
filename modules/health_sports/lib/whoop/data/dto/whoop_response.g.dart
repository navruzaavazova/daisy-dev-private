// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'whoop_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WhoopResponse _$WhoopResponseFromJson(Map<String, dynamic> json) =>
    WhoopResponse(
      data: json['data'] == null
          ? null
          : WhoopDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$WhoopResponseToJson(WhoopResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
