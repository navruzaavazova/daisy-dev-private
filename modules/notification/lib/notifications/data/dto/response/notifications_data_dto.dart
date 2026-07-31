import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notification/notification.dart';

part 'notifications_data_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NotificationsDataDto {
  const NotificationsDataDto({
    required this.unreadCount,
    required this.groups,
    this.nextCursor,
    this.hasMore = false,
  });

  factory NotificationsDataDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationsDataDtoFromJson(json);

  final int unreadCount;
  final List<NotificationGroupDto> groups;
  final String? nextCursor;
  final bool hasMore;
}

// Example JSON response
// {
//   "success": true,
//   "message": "Notifications retrieved successfully.",
//   "data": {
//     "unread_count": 2,
//     "groups": [
//       {
//         "key": "today",
//         "date": "2026-07-18",
//         "items": [
//           {
//             "id": "ntf_8f3a21",
//             "category": "reminder",
//             "title": "Time for Active Rest",
//             "subtitle": "Starts at 3:00 PM. Ready to begin?",
//             "created_at": "2026-07-18T09:58:00Z",
//             "is_read": false,
//             "deep_link": null,
//             "entity_type": null,
//             "entity_id": null
//           }
//         ]
//       }
//     ],
//     "next_cursor": "eyJjcmVhdGVkX2F0IjoiMjAyNi0wNy0xOFQwOTo1ODowMCswMDowMCJ9",
//     "has_more": true
//   }
// }
