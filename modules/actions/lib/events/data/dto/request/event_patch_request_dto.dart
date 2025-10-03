import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_patch_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class EventPatchRequestDto {
  const EventPatchRequestDto({
    this.customEventId,
    this.task,
    this.title,
    this.description,
    this.startTime,
    this.endTime,
    this.subCategory,
    this.status,
    this.isSyncedWithGoogleCalendar,
    this.isSyncedWithAppleCalendar,
    this.relatedPeople,

    });
    final String? customEventId;
    final int? task;
    final String? title;
    final String? description;
    final DateTime? startTime;
    final DateTime? endTime;
    final int? subCategory;
    final String? status;
    final String? source = "manual";
    final bool? isVoiceAdded = false;
    final bool? isSyncedWithGoogleCalendar;
    final bool? isSyncedWithAppleCalendar;
    final List<int>? relatedPeople;

  Map<String, dynamic> toJson() => _$EventPatchRequestDtoToJson(this);
}
