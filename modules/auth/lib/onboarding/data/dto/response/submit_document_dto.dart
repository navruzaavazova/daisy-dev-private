import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_document_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class SubmitDocumentDto {
  const SubmitDocumentDto({
    required this.status,
  });

  factory SubmitDocumentDto.fromJson(Map<String, dynamic> json) =>
      _$SubmitDocumentDtoFromJson(json);

  final String status;
}
