// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorDetailDto _$ErrorDetailDtoFromJson(Map<String, dynamic> json) =>
    ErrorDetailDto(
      code: json['error'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ErrorDetailDtoToJson(ErrorDetailDto instance) =>
    <String, dynamic>{
      'error': instance.code,
      'message': instance.message,
    };
