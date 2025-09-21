import 'package:actions/actions.dart';

class EventsListResponseModel {
  const EventsListResponseModel({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<EventResponseModel> results;

  EventsListResponseModel copyWith({
    int? count,
    String? next,
    String? previous,
    List<EventResponseModel>? results,
  }) {
    return EventsListResponseModel(
      count: count ?? this.count,
      next: next ?? this.next,
      previous: previous ?? this.previous,
      results: results ?? this.results,
    );
  }
}
