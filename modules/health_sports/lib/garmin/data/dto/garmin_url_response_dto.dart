import 'package:freezed_annotation/freezed_annotation.dart';

part 'garmin_url_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GarminUrlResponseDto {
  const GarminUrlResponseDto({
    required this.url,
  });
  factory GarminUrlResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GarminUrlResponseDtoFromJson(json);

  final String url;
}
