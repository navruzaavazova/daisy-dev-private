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
  });
  final String? category;
  final bool? isSyncWithAppleCalendar;
  final String? q;
  final String? ordering;
  final int? pageSize;
}

class FetchNextPageEvent extends GetEventsListEvent {
  const FetchNextPageEvent(this.url);

  /// Link from next in response
  final String url;
}

class FetchPreviousPageEvent extends GetEventsListEvent {
  const FetchPreviousPageEvent(this.url);

  /// Link from previous in response
  final String url;
}
