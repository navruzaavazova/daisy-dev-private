// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garmin_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GarminResponse _$GarminResponseFromJson(Map<String, dynamic> json) =>
    GarminResponse(
      data: json['data'] == null
          ? null
          : GarminDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GarminResponseToJson(GarminResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
