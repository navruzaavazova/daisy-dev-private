import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TaskDto {
  const TaskDto({
    required this.id,
    required this.title,
    required this.status,
    required this.isVoiceAdded,
    required this.createdAt,
    this.subCategory,
    this.subCategoryDisplay,
    this.categoryDisplay,
    this.statusDisplay,
    this.startTime,
    this.endTime,
    this.completedAt,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) =>
      _$TaskDtoFromJson(json);

  final int id;
  final String title;
  final int? subCategory;
  final String? subCategoryDisplay;
  final String? categoryDisplay;
  final DateTime? startTime;
  final DateTime? endTime;
  final String status;
  final String? statusDisplay;
  final bool isVoiceAdded;
  final DateTime? completedAt;
  final DateTime createdAt;
}
