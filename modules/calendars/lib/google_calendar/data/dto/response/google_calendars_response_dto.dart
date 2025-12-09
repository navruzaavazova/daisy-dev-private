import 'package:freezed_annotation/freezed_annotation.dart';

part 'google_calendars_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoogleCalendarsResponseDto {
  const GoogleCalendarsResponseDto({
    required this.kind,
    required this.etag,
    required this.id,
    required this.summary,
    this.timeZone,
    this.colorId,
    this.backgroundColor,
    this.foregroundColor,
    this.selected,
    this.accessRole,
    this.primary,
  });
  factory GoogleCalendarsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GoogleCalendarsResponseDtoFromJson(json);

  final String? kind;
  final String? etag;
  final String id;
  final String summary;
  final String? timeZone;
  final String? colorId;
  final String? backgroundColor;
  final String? foregroundColor;
  final bool? selected;
  final String? accessRole;
  final bool? primary;
}

// [
//   {
//     "kind": "calendar#calendarListEntry",
//     "etag": "\"1756360497017051\"",
//     "id": "navruza.mobile@gmail.com",
//     "summary": "navruza.mobile@gmail.com",
//     "timeZone": "Asia/Riyadh",
//     "colorId": "14",
//     "backgroundColor": "#9fe1e7",
//     "foregroundColor": "#000000",
//     "selected": true,
//     "accessRole": "owner",
//     "defaultReminders": [
//       {
//         "method": "popup",
//         "minutes": 30
//       }
//     ],
//     "notificationSettings": {
//       "notifications": [
//         {
//           "type": "eventCreation",
//           "method": "email"
//         },
//         {
//           "type": "eventChange",
//           "method": "email"
//         },
//         {
//           "type": "eventCancellation",
//           "method": "email"
//         },
//         {
//           "type": "eventResponse",
//           "method": "email"
//         }
//       ]
//     },
//     "primary": true,
//     "conferenceProperties": {
//       "allowedConferenceSolutionTypes": [
//         "hangoutsMeet"
//       ]
//     }
//   },
//   {
//     "kind": "calendar#calendarListEntry",
//     "etag": "\"1764913745500655\"",
//     "id": "ru.saudiarabian.official#holiday@group.v.calendar.google.com",
//     "summary": "Праздники Саудовской Аравии",
//     "description": "Праздники Саудовской Аравии",
//     "timeZone": "Asia/Riyadh",
//     "colorId": "8",
//     "backgroundColor": "#16a765",
//     "foregroundColor": "#000000",
//     "selected": true,
//     "accessRole": "reader",
//     "defaultReminders": [],
//     "conferenceProperties": {
//       "allowedConferenceSolutionTypes": [
//         "hangoutsMeet"
//       ]
//     }
//   }
// ]