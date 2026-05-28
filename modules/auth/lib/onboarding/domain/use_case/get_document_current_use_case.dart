import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class GetDocumentCurrentUseCase
    extends UseCase<DocumentModel, GetDocumentCurrentParams> {
  const GetDocumentCurrentUseCase({
    required DocumentsRepository repository,
  }) : _repository = repository;

  final DocumentsRepository _repository;

  @override
  FutureOr<DocumentModel> makeRequest(
    GetDocumentCurrentParams params,
  ) =>
      _repository.getDocumentCurrent(params);
}
