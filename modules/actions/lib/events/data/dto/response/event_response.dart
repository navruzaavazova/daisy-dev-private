import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'event_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EventResponse extends BaseResponse<EventDto> {
  EventResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory EventResponse.fromJson(Map<String, dynamic> json) =>
      _$EventResponseFromJson(json);
}
