import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_list_response_dto.g.dart';
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class EventsListResponseDto {
  const EventsListResponseDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory EventsListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EventsListResponseDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<EventResponseDto> results;
}
