import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_query_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class TaskQueryRequestDto {
  const TaskQueryRequestDto({
    this.completedDateFrom,
    this.completedDateTo,
    this.endDateFrom,
    this.endDateTo,
    this.isVoiceAdded,
    this.ordering,
    this.page,
    this.pageSize,
    this.search,
    this.startDateFrom,
    this.startDateTo,
    this.status,
    this.subCategory,
  });

  final String? completedDateFrom;
  final String? completedDateTo;
  final String? endDateFrom;
  final String? endDateTo;
  final bool? isVoiceAdded;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? search;
  final String? startDateFrom;
  final String? startDateTo;
  final String? status;
  final int? subCategory;

  Map<String, dynamic> toJson() => _$TaskQueryRequestDtoToJson(this);
}
