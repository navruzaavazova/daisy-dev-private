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
