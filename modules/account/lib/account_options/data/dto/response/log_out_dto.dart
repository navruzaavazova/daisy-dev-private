import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_out_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class LogOutDto {
  const LogOutDto({
    required this.detail,
  });
  factory LogOutDto.fromJson(Map<String, dynamic> json) => _$LogOutDtoFromJson(json);

  final String detail;
}
