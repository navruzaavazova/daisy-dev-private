import 'package:freezed_annotation/freezed_annotation.dart';

part 'privacy_document_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class PrivacyDocumentDto {
  const PrivacyDocumentDto({
    required this.id,
    required this.document,
    required this.documentType,
    required this.documentTitle,
    required this.version,
    required this.language,
    required this.content,
    required this.summaryOfChanges,
    required this.effectiveDate,
    required this.isPublished,
    required this.publishedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PrivacyDocumentDto.fromJson(Map<String, dynamic> json) =>
      _$PrivacyDocumentDtoFromJson(json);

  final int id;
  final String document;
  final String documentType;
  final String documentTitle;
  final String version;
  final String language;
  final String content;
  final String? summaryOfChanges;
  final String effectiveDate;
  final bool isPublished;
  final String? publishedAt;
  final String createdAt;
  final String updatedAt;
}
