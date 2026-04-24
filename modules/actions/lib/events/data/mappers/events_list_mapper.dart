import 'package:actions/actions.dart';

extension EventsListMapper on EventsListDto {
  EventsListResponseModel toEntity() {
    return EventsListResponseModel(
      count: count,
      next: next,
      previous: previous,
      results: results.map((dto) => dto.onEntity()).toList(),
    );
  }
}
