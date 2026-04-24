// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operations_by_type_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OperationsByTypeDto _$OperationsByTypeDtoFromJson(Map<String, dynamic> json) =>
    OperationsByTypeDto(
      create: (json['create'] as num).toInt(),
      update: (json['update'] as num).toInt(),
      delete: (json['delete'] as num).toInt(),
    );

Map<String, dynamic> _$OperationsByTypeDtoToJson(
        OperationsByTypeDto instance) =>
    <String, dynamic>{
      'create': instance.create,
      'update': instance.update,
      'delete': instance.delete,
    };
