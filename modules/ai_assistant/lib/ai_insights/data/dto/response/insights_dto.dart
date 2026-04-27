import 'package:freezed_annotation/freezed_annotation.dart';

part 'insights_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class InsightsDto {
  const InsightsDto({
    this.highlight,
    this.recommendation,
  });
  factory InsightsDto.fromJson(Map<String, dynamic> json) => _$InsightsDtoFromJson(json);

  final String? highlight;
  final String? recommendation;
}
