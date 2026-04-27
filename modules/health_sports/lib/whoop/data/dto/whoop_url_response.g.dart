// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'whoop_url_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WhoopUrlResponse _$WhoopUrlResponseFromJson(Map<String, dynamic> json) =>
    WhoopUrlResponse(
      data: json['data'] == null
          ? null
          : WhoopUrlDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$WhoopUrlResponseToJson(WhoopUrlResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
