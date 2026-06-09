import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_query_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class ActivityQueryRequestDto {
  const ActivityQueryRequestDto({
    this.category,
    this.endDateFrom,
    this.endToDate,
    this.isVoiceAdded,
    this.ordering,
    this.page,
    this.pageSize,
    this.q,
    this.source,
    this.startDateFrom,
    this.startDateTo,
    this.status,
    this.subCategory,
    this.taskId,
    this.includeHealthRecords,
  });
  final int? category;
  final String? endDateFrom;
  final String? endToDate;
  final bool? isVoiceAdded;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? q;
  final String? source;
  final String? startDateFrom;
  final String? startDateTo;
  final String? status;
  final String? subCategory;
  final int? taskId;
  final bool? includeHealthRecords;

  Map<String, dynamic> toJson() => _$ActivityQueryRequestDtoToJson(this);
}
