import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';

class DeleteInteractionUseCase
    extends UseCase<void, DeleteInteractionUseCaseParams> {
  const DeleteInteractionUseCase({
    required InteractionsRepository repository,
  }) : _repository = repository;
  final InteractionsRepository _repository;
  @override
  FutureOr<void> makeRequest(
      DeleteInteractionUseCaseParams params) {
    return _repository.deleteInteraction(
      params: params,
    );
  }
}