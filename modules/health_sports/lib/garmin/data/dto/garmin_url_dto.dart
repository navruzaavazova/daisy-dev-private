import 'package:freezed_annotation/freezed_annotation.dart';

part 'garmin_url_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GarminUrlDto {
  const GarminUrlDto({
    required this.url,
  });
  factory GarminUrlDto.fromJson(Map<String, dynamic> json) => _$GarminUrlDtoFromJson(json);

  final String url;
}
