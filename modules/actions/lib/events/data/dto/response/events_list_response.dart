import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'events_list_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EventsListResponse extends BaseResponse<EventsListDto> {
  EventsListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory EventsListResponse.fromJson(Map<String, dynamic> json) =>
      _$EventsListResponseFromJson(json);
}
