import 'package:calendars/calendars.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_google_calendar_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GetGoogleCalendarResponse extends BaseResponse<GetGoogleCalendarDto> {
  GetGoogleCalendarResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GetGoogleCalendarResponse.fromJson(Map<String, dynamic> json) =>
      _$GetGoogleCalendarResponseFromJson(json);
}
