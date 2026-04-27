import 'package:freezed_annotation/freezed_annotation.dart';

part 'whoop_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class WhoopDto {
  const WhoopDto({
    required this.detail,
  });
  factory WhoopDto.fromJson(Map<String, dynamic> json) => _$WhoopDtoFromJson(json);

  final String detail;
}
