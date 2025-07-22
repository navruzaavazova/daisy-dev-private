import 'package:json_annotation/json_annotation.dart';

part 'error_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ErrorDto {
  const ErrorDto({
    this.error,
    this.errors,
  });

  factory ErrorDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorDtoFromJson(json);

  final String? error;
  final Map<String, List<String>>? errors;
}
