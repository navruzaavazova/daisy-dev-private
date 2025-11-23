import 'package:freezed_annotation/freezed_annotation.dart';

part 'garmin_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GarminResponseDto {
  const GarminResponseDto({
    required this.detail,
  });
  factory GarminResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GarminResponseDtoFromJson(json);

  final String detail;
}
