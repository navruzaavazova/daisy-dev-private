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
}
