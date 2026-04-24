import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class PutEventUseCase
    extends UseCase<EventResponseModel, PatchEventUseCasParams> {
  const PutEventUseCase({required EventsRepository repository})
      : _repository = repository;
  final EventsRepository _repository;
  @override
  FutureOr<EventResponseModel> makeRequest(PatchEventUseCasParams params) =>
      _repository.putEvent(
        params: params,
        id: params.id,
      );
}
