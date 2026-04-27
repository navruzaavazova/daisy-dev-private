import 'package:freezed_annotation/freezed_annotation.dart';

part 'garmin_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GarminDto {
  const GarminDto({
    required this.detail,
  });
  factory GarminDto.fromJson(Map<String, dynamic> json) => _$GarminDtoFromJson(json);

  final String detail;
}
