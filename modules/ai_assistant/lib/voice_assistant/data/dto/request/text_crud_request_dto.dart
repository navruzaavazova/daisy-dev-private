import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_crud_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class TextCrudRequestDto {
  const TextCrudRequestDto({
    required this.text,
  });
  Map<String, dynamic> toJson() => _$TextCrudRequestDtoToJson(this);

  final String text;
}
