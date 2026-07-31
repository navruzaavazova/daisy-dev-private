import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_sessions_query_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class RelaxationSessionsQueryDto {
  const RelaxationSessionsQueryDto({
    this.kind,
    this.page,
    this.pageSize,
    this.dateFrom,
    this.dateTo,
    this.search,
    this.ordering,
  });

  final String? kind;
  final int? page;
  final int? pageSize;

  /// `YYYY-MM-DD`.
  final String? dateFrom;
  final String? dateTo;
  final String? search;
  final String? ordering;

  Map<String, dynamic> toJson() => _$RelaxationSessionsQueryDtoToJson(this);
}
