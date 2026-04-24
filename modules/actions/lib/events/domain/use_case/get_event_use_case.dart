import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class GetEventUseCase extends UseCase<EventResponseModel, EventId> {
  const GetEventUseCase({
    required EventsRepository repository,
  }) : _repository = repository;
  final EventsRepository _repository;
  @override
  Future<EventResponseModel> makeRequest(EventId params) {
    return _repository.getEventInfo(id: params);
  }
}
