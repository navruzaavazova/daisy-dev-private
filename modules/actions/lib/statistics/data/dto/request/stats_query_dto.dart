import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_query_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class StatsQueryDto {
  const StatsQueryDto({
    this.startTime,
    this.endTime,
    this.categoryId,
    this.subCategoryId,
    this.compact,
    this.source,
  });

  Map<String, dynamic> toJson() => _$StatsQueryDtoToJson(this);

  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
  final int? subCategoryId;
  final bool? compact;
  final String? source;
}
