import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class PatchEventUseCase extends UseCase<EventResponseModel, PatchEventUseCasParams>{
  const PatchEventUseCase({required EventRepository repository})
      : _repository = repository;
  final EventRepository _repository;
  @override
  FutureOr<EventResponseModel> makeRequest(PatchEventUseCasParams params) => _repository.patchEvent(
    params: params,
    id: params.id,
  );

}