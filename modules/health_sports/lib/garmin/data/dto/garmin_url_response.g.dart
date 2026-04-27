// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garmin_url_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GarminUrlResponse _$GarminUrlResponseFromJson(Map<String, dynamic> json) =>
    GarminUrlResponse(
      data: json['data'] == null
          ? null
          : GarminUrlDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GarminUrlResponseToJson(GarminUrlResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
