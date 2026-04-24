import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class PatchEventUseCase
    extends UseCase<EventResponseModel, PatchEventUseCasParams> {
  const PatchEventUseCase({required EventsRepository repository})
      : _repository = repository;
  final EventsRepository _repository;
  @override
  FutureOr<EventResponseModel> makeRequest(PatchEventUseCasParams params) =>
      _repository.patchEvent(
        params: params,
        id: params.id,
      );
}
