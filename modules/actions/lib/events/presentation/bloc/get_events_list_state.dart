part of 'get_events_list_bloc.dart';

@freezed
abstract class GetEventsListState with _$GetEventsListState {
  const factory GetEventsListState({
    @Default(Statuses.initial) Statuses status,
    EventsListResponseModel? eventsList,
    
    Failure? error,
  }) = _GetEventsListState;
  const GetEventsListState._();
}