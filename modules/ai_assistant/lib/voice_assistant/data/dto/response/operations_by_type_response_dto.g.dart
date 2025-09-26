// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operations_by_type_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OperationsByTypeResponseDto _$OperationsByTypeResponseDtoFromJson(
        Map<String, dynamic> json) =>
    OperationsByTypeResponseDto(
      create: (json['create'] as num).toInt(),
      update: (json['update'] as num).toInt(),
      delete: (json['delete'] as num).toInt(),
    );

Map<String, dynamic> _$OperationsByTypeResponseDtoToJson(
        OperationsByTypeResponseDto instance) =>
    <String, dynamic>{
      'create': instance.create,
      'update': instance.update,
      'delete': instance.delete,
    };
