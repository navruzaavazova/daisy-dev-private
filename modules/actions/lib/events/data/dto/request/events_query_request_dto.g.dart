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
      isSyncedWithAppleCalendar: json['is_synced_with_apple_calendar'] as bool?,
      isVoiceAdded: json['is_voice_added'] as bool?,
      ordering: json['ordering'] as String?,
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
      if (instance.category case final value?) 'category': value,
      if (instance.completedDateFrom case final value?)
        'completed_date_from': value,
      if (instance.completedDateTo case final value?)
        'completed_date_to': value,
      if (instance.endDateFrom case final value?) 'end_date_from': value,
      if (instance.endDateTo case final value?) 'end_date_to': value,
      if (instance.isSyncedWithGoogleCalendar case final value?)
        'is_synced_with_google_calendar': value,
      if (instance.isSyncedWithAppleCalendar case final value?)
        'is_synced_with_apple_calendar': value,
      if (instance.isVoiceAdded case final value?) 'is_voice_added': value,
      if (instance.ordering case final value?) 'ordering': value,
      if (instance.page case final value?) 'page': value,
      if (instance.pageSize case final value?) 'page_size': value,
      if (instance.q case final value?) 'q': value,
      if (instance.source case final value?) 'source': value,
      if (instance.startDateFrom case final value?) 'start_date_from': value,
      if (instance.startDateTo case final value?) 'start_date_to': value,
      if (instance.status case final value?) 'status': value,
      if (instance.subCategory case final value?) 'sub_category': value,
      if (instance.taskId case final value?) 'task_id': value,
    };
