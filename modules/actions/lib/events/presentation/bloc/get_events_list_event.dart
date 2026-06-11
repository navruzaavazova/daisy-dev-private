part of 'get_events_list_bloc.dart';

@immutable
abstract class GetEventsListEvent {
  const GetEventsListEvent();
}

class FetchEventsListEvent extends GetEventsListEvent {
  const FetchEventsListEvent({
    this.category,
    this.q,
    this.isSyncWithAppleCalendar,
    this.ordering,
    this.pageSize,
    this.page,
  });
  final String? category;
  final bool? isSyncWithAppleCalendar;
  final String? q;
  final String? ordering;
  final int? pageSize;
  final int? page;
}

/// Resets the list to page 1 for a new search [q]. Handled with a
/// debounce+restartable transformer so rapid typing issues at most one request
/// after the user pauses (see [GetEventsListBloc]).
class SearchEventsListEvent extends GetEventsListEvent {
  const SearchEventsListEvent({
    this.q,
    this.category,
    this.ordering,
    this.pageSize,
  });
  final String? q;
  final String? category;
  final String? ordering;
  final int? pageSize;
}

class FetchEventsListWithUpdateEvent extends GetEventsListEvent {
  const FetchEventsListWithUpdateEvent({
    this.category,
    this.q,
    this.isSyncWithAppleCalendar,
    this.ordering,
    this.pageSize,
    this.page,
  });
  final String? category;
  final bool? isSyncWithAppleCalendar;
  final String? q;
  final String? ordering;
  final int? pageSize;
  final int? page;
}
