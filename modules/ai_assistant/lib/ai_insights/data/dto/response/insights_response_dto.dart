import 'package:freezed_annotation/freezed_annotation.dart';

part 'insights_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class InsightsResponseDto {
  const InsightsResponseDto({
    this.highlight,
    this.recommendation,
  });
  factory InsightsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InsightsResponseDtoFromJson(json);

  final String? highlight;
  final String? recommendation;
}
