// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_sessions_query_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationSessionsQueryDto _$RelaxationSessionsQueryDtoFromJson(Map<String, dynamic> json) =>
    RelaxationSessionsQueryDto(
      kind: json['kind'] as String?,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['page_size'] as num?)?.toInt(),
      dateFrom: json['date_from'] as String?,
      dateTo: json['date_to'] as String?,
      search: json['search'] as String?,
      ordering: json['ordering'] as String?,
    );

Map<String, dynamic> _$RelaxationSessionsQueryDtoToJson(RelaxationSessionsQueryDto instance) => <String, dynamic>{
      if (instance.kind case final value?) 'kind': value,
      if (instance.page case final value?) 'page': value,
      if (instance.pageSize case final value?) 'page_size': value,
      if (instance.dateFrom case final value?) 'date_from': value,
      if (instance.dateTo case final value?) 'date_to': value,
      if (instance.search case final value?) 'search': value,
      if (instance.ordering case final value?) 'ordering': value,
    };
