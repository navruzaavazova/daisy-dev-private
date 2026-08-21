import 'package:freezed_annotation/freezed_annotation.dart';

part 'reports_overview_request_dto.g.dart';

/// Query-параметры `GET /api/v1/reports/`.
@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class ReportsOverviewRequestDto {
  const ReportsOverviewRequestDto({required this.period});

  final String period;

  Map<String, dynamic> toJson() => _$ReportsOverviewRequestDtoToJson(this);
}
