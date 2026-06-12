import 'package:account/account.dart';

extension PrivacyDocumentMapper on PrivacyDocumentDto {
  PrivacyDocumentModel toEntity() {
    return PrivacyDocumentModel(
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
