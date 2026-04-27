import 'package:calendars/calendars.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'google_calendars_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GoogleCalendarsResponse extends BaseResponse<List<GoogleCalendarsDto>> {
  GoogleCalendarsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GoogleCalendarsResponse.fromJson(Map<String, dynamic> json) =>
      _$GoogleCalendarsResponseFromJson(json);
}
