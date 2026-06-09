import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_document_request_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SubmitDocumentRequestDto {
  const SubmitDocumentRequestDto({
    required this.email,
    required this.consents,
    this.source,
    this.metadata,
    this.website,
  });

  factory SubmitDocumentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SubmitDocumentRequestDtoFromJson(json);

  final String email;
  final List<ConsentDto> consents;
  final String? source;
  final Map<String, dynamic>? metadata;
  final String? website;

  Map<String, dynamic> toJson() => _$SubmitDocumentRequestDtoToJson(this);
}
