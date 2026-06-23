// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorDetailDto _$ErrorDetailDtoFromJson(Map<String, dynamic> json) =>
    ErrorDetailDto(
      code: json['code'] as String?,
      message: json['message'] as String?,
      details: json['details'] == null
          ? null
          : DetailsDto.fromJson(json['details'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ErrorDetailDtoToJson(ErrorDetailDto instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'details': instance.details,
    };
