import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_current_request_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class DocumentCurrentRequestDto {
  const DocumentCurrentRequestDto({
    required this.slug,
    this.language,
  });

  factory DocumentCurrentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DocumentCurrentRequestDtoFromJson(json);

  final String slug;
  final String? language;

  Map<String, dynamic> toJson() => _$DocumentCurrentRequestDtoToJson(this);
}
