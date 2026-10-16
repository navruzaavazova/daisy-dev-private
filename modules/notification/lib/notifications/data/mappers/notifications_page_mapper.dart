import 'package:notification/notification.dart';

extension NotificationItemMapper on NotificationItemDto {
  NotificationModel toEntity() {
    return NotificationModel(
      id: id,
      category: NotificationCategory.fromValue(category),
      title: title,
      subtitle: subtitle,
      createdAt: createdAt,
      isRead: isRead,
      deepLink: deepLink,
      entityType: entityType,
      entityId: entityId,
    );
  }
}

extension NotificationGroupMapper on NotificationGroupDto {
  NotificationGroupModel toEntity() {
    return NotificationGroupModel(
      key: key,
      date: date,
      items: items.map((dto) => dto.toEntity()).toList(),
    );
  }
}

extension NotificationsPageMapper on NotificationsDataDto {
  NotificationsPageModel toEntity() {
    return NotificationsPageModel(
      unreadCount: unreadCount,
      groups: collapseNotificationGroups(
        groups.map((dto) => dto.toEntity()).toList(),
      ),
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
  }
}
