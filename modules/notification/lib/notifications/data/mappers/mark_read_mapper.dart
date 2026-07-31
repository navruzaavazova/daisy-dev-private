import 'package:notification/notification.dart';

extension MarkReadMapper on MarkReadDto {
  MarkReadResultModel toEntity() {
    return MarkReadResultModel(
      id: id,
      isRead: isRead,
      readAt: readAt,
      unreadCount: unreadCount,
    );
  }
}

extension MarkAllReadMapper on MarkAllReadDto {
  MarkAllReadResultModel toEntity() {
    return MarkAllReadResultModel(
      updatedCount: updatedCount,
      unreadCount: unreadCount,
    );
  }
}
