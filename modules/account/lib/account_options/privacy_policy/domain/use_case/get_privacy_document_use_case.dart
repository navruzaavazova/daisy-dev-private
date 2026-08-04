import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class GetPrivacyDocumentUseCase
    extends UseCase<PrivacyDocumentModel, GetPrivacyDocumentParams> {
  const GetPrivacyDocumentUseCase({
    required PrivacyDocumentRepository repository,
  }) : _repository = repository;

  final PrivacyDocumentRepository _repository;

  @override
  FutureOr<PrivacyDocumentModel> makeRequest(
    GetPrivacyDocumentParams params,
  ) =>
      _repository.getDocumentCurrent(params);
}
