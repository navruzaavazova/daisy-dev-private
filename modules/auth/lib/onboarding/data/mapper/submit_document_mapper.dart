import 'package:auth/auth.dart';

extension SubmitDocumentMapper on SubmitDocumentDto {
  SubmitDocumentModel toEntity() {
    return SubmitDocumentModel(
      status: status,
    );
  }
}
