import 'package:freezed_annotation/freezed_annotation.dart';

part 'patch_activity_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class PatchActivityDto {
  const PatchActivityDto({
    required this.customActivityId,
    this.event,
    this.title,
    this.startTime,
    this.endTime,
    this.subCategory,
    this.status,
  });

  final String customActivityId;
  final int? event;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final int? subCategory;
  final String? status;
  final bool isVoiceAdded = false;

  Map<String, dynamic> toJson() => _$PatchActivityDtoToJson(this);
}
