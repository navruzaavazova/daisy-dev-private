// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_query_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventsQueryRequestDto _$EventsQueryRequestDtoFromJson(
        Map<String, dynamic> json) =>
    EventsQueryRequestDto(
      category: json['category'] as String?,
      completedDateFrom: json['completed_date_from'] as String?,
      completedDateTo: json['completed_date_to'] as String?,
      endDateFrom: json['end_date_from'] as String?,
      endDateTo: json['end_date_to'] as String?,
      isSyncedWithGoogleCalendar:
          json['is_synced_with_google_calendar'] as bool?,
      isVoiceAdded: json['is_voice_added'] as bool?,
      ordering: json['ordering'] as String? ?? "-start_time",
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['page_size'] as num?)?.toInt(),
      q: json['q'] as String?,
      source: json['source'] as String?,
      startDateFrom: json['start_date_from'] as String?,
      startDateTo: json['start_date_to'] as String?,
      status: json['status'] as String?,
      subCategory: json['sub_category'] as String?,
      taskId: (json['task_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$EventsQueryRequestDtoToJson(
        EventsQueryRequestDto instance) =>
    <String, dynamic>{
      'category': instance.category,
      'completed_date_from': instance.completedDateFrom,
      'completed_date_to': instance.completedDateTo,
      'end_date_from': instance.endDateFrom,
      'end_date_to': instance.endDateTo,
      'is_synced_with_google_calendar': instance.isSyncedWithGoogleCalendar,
      'is_voice_added': instance.isVoiceAdded,
      'ordering': instance.ordering,
      'page': instance.page,
      'page_size': instance.pageSize,
      'q': instance.q,
      'source': instance.source,
      'start_date_from': instance.startDateFrom,
      'start_date_to': instance.startDateTo,
      'status': instance.status,
      'sub_category': instance.subCategory,
      'task_id': instance.taskId,
    };
