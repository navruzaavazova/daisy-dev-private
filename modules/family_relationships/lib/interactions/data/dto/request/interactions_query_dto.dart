import 'package:freezed_annotation/freezed_annotation.dart';

part 'interactions_query_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class InteractionsQueryDto {
  const InteractionsQueryDto({
    this.createdAtFrom,
    this.createdAtTo,
    this.interactionType,
    this.ordering,
    this.page,
    this.pageSize,
    this.status,

  });
  final DateTime? createdAtFrom;
  final DateTime? createdAtTo;
  final String? interactionType;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? status;

  Map<String, dynamic> toJson() => _$InteractionsQueryDtoToJson(this);
}
