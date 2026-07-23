import 'package:notification/notification.dart';

class NotificationsPageModel {
  const NotificationsPageModel({
    required this.unreadCount,
    required this.groups,
    this.nextCursor,
    this.hasMore = false,
  });

  final int unreadCount;
  final List<NotificationGroupModel> groups;
  final String? nextCursor;
  final bool hasMore;

  NotificationsPageModel copyWith({
    int? unreadCount,
    List<NotificationGroupModel>? groups,
    String? nextCursor,
    bool? hasMore,
  }) {
    return NotificationsPageModel(
      unreadCount: unreadCount ?? this.unreadCount,
      groups: groups ?? this.groups,
      nextCursor: nextCursor ?? this.nextCursor,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
