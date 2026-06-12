import 'package:account/account.dart';

abstract interface class PrivacyDocumentRepository {
  Future<PrivacyDocumentModel> getDocumentCurrent(
    GetPrivacyDocumentParams params,
  );
}
