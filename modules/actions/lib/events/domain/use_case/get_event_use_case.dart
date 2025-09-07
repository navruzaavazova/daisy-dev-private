import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class GetEventUseCase extends UseCase<EventResponseModel, EventId>{
  const GetEventUseCase({
    required EventRepository repository,
  }) : _repository = repository;
  final EventRepository _repository;
  @override
  Future<EventResponseModel> makeRequest(EventId params) {
    return _repository.getEventInfo(id: params);
  }
}