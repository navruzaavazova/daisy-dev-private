import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';

class GetInteractionUseCase
    extends UseCase<GetInteractionsModel, InteractionsQueryUseCaseParams> {
  const GetInteractionUseCase({
    required InteractionsRepository repository,
  }) : _repository = repository;
  final InteractionsRepository _repository;
  @override
  FutureOr<GetInteractionsModel> makeRequest(
      InteractionsQueryUseCaseParams params) {
    return _repository.getInteractions(
      query: params,
    );
  }
}
