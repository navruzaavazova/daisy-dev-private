import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_list_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class EventsListDto {
  const EventsListDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory EventsListDto.fromJson(Map<String, dynamic> json) => _$EventsListDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<EventDto> results;
}
