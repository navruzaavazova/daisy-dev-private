import 'package:auth/auth.dart';

abstract interface class DocumentsRepository {
  Future<DocumentModel> getDocumentCurrent(
    GetDocumentCurrentParams params,
  );

  Future<SubmitDocumentModel> submitDocument(SubmitDocumentParams params);
}
