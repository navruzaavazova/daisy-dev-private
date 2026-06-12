import 'package:freezed_annotation/freezed_annotation.dart';

part 'privacy_document_request_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PrivacyDocumentRequestDto {
  const PrivacyDocumentRequestDto({
    required this.slug,
    this.language,
  });

  factory PrivacyDocumentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$PrivacyDocumentRequestDtoFromJson(json);

  final String slug;
  final String? language;

  Map<String, dynamic> toJson() => _$PrivacyDocumentRequestDtoToJson(this);
}
