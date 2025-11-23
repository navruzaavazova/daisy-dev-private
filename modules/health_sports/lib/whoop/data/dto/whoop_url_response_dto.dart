import 'package:freezed_annotation/freezed_annotation.dart';

part 'whoop_url_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class WhoopUrlResponseDto {
  const WhoopUrlResponseDto({
    required this.url,
  });
  factory WhoopUrlResponseDto.fromJson(Map<String, dynamic> json) =>
      _$WhoopUrlResponseDtoFromJson(json);

  final String url;
}
