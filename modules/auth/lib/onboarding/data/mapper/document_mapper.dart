import 'package:auth/auth.dart';

extension DocumentMapper on DocumentCurrentDto {
  DocumentModel toEntity() {
    return DocumentModel(
      id: id,
      document: document,
      documentType: documentType,
      documentTitle: documentTitle,
      version: version,
      language: language,
      content: content,
      summaryOfChanges: summaryOfChanges,
      effectiveDate: effectiveDate,
      isPublished: isPublished,
      publishedAt: publishedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
