part of 'get_events_list_bloc.dart';

@immutable
abstract class GetEventsListEvent {
  const GetEventsListEvent();
}

class FetchEventsListEvent extends GetEventsListEvent {
  const FetchEventsListEvent({
    this.q,
    this.ordering,
    this.pageSize,
    this.endDateTo,
  });
  final String? q;
  final String? ordering;
  final int? pageSize;
  final String? endDateTo;
}
