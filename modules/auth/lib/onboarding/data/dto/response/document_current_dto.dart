import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_current_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class DocumentCurrentDto {
  const DocumentCurrentDto({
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

  factory DocumentCurrentDto.fromJson(Map<String, dynamic> json) =>
      _$DocumentCurrentDtoFromJson(json);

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
