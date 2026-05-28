import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SubmitDocumentUseCase extends UseCase<void, SubmitDocumentParams> {
  const SubmitDocumentUseCase({
    required DocumentsRepository repository,
  }) : _repository = repository;

  final DocumentsRepository _repository;

  @override
  FutureOr<void> makeRequest(SubmitDocumentParams params) =>
      _repository.submitDocument(params);
}
