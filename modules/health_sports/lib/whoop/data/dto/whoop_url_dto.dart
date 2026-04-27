import 'package:freezed_annotation/freezed_annotation.dart';

part 'whoop_url_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class WhoopUrlDto {
  const WhoopUrlDto({
    required this.url,
  });
  factory WhoopUrlDto.fromJson(Map<String, dynamic> json) => _$WhoopUrlDtoFromJson(json);

  final String url;
}
