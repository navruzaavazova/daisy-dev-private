import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';

class EditInteractionUseCase
    extends UseCase<InteractionModel, EditInteractionUseCaseParams> {
  const EditInteractionUseCase({
    required InteractionsRepository repository,
  }) : _repository = repository;
  final InteractionsRepository _repository;
  @override
  FutureOr<InteractionModel> makeRequest(
      EditInteractionUseCaseParams params) {
    return _repository.editInteraction(
      params: params,
    );
  }
}