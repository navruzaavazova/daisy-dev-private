// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interactions_query_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InteractionsQueryDto _$InteractionsQueryDtoFromJson(
        Map<String, dynamic> json) =>
    InteractionsQueryDto(
      createdAtFrom: json['created_at_from'] == null
          ? null
          : DateTime.parse(json['created_at_from'] as String),
      createdAtTo: json['created_at_to'] == null
          ? null
          : DateTime.parse(json['created_at_to'] as String),
      interactionType: json['interaction_type'] as String?,
      ordering: json['ordering'] as String?,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['page_size'] as num?)?.toInt(),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$InteractionsQueryDtoToJson(
        InteractionsQueryDto instance) =>
    <String, dynamic>{
      if (instance.createdAtFrom?.toIso8601String() case final value?)
        'created_at_from': value,
      if (instance.createdAtTo?.toIso8601String() case final value?)
        'created_at_to': value,
      if (instance.interactionType case final value?) 'interaction_type': value,
      if (instance.ordering case final value?) 'ordering': value,
      if (instance.page case final value?) 'page': value,
      if (instance.pageSize case final value?) 'page_size': value,
      if (instance.status case final value?) 'status': value,
    };
