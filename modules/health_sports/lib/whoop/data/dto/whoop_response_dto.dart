import 'package:freezed_annotation/freezed_annotation.dart';

part 'whoop_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class WhoopResponseDto {
  const WhoopResponseDto({
    required this.detail,
  });
  factory WhoopResponseDto.fromJson(Map<String, dynamic> json) =>
      _$WhoopResponseDtoFromJson(json);

  final String detail;
}
