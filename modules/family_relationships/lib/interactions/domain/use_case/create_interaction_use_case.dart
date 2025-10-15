import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';

class CreateInteractionUseCase
    extends UseCase<InteractionModel, CreateInteractionUseCaseParams> {
  const CreateInteractionUseCase({
    required InteractionsRepository repository,
  }) : _repository = repository;
  final InteractionsRepository _repository;
  @override
  FutureOr<InteractionModel> makeRequest(
      CreateInteractionUseCaseParams params) {
    return _repository.createInteraction(
      params: params,
    );
  }
}
