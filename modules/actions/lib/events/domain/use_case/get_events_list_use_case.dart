import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class GetEventsListUseCase
    extends UseCase<EventsListResponseModel, EventQueryUseCaseParams?> {
  const GetEventsListUseCase({
    required EventsRepository repository,
  }) : _repository = repository;
  final EventsRepository _repository;
  @override
  Future<EventsListResponseModel> makeRequest(EventQueryUseCaseParams? params) {
    return _repository.getEventsList(query: params);
  }
}
