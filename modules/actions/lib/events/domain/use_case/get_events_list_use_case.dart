import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class GetEventsListUseCase extends UseCase<EventsListResponseModel, EventQueryUseCaseParams?>{
  const GetEventsListUseCase({
    required EventRepository repository,
  }) : _repository = repository;
  final EventRepository _repository;
  @override
  Future<EventsListResponseModel> makeRequest(EventQueryUseCaseParams? params) {
    return _repository.getEventsList(query: params);
  }
}