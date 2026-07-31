import 'package:notification/notification.dart';

abstract interface class NotificationsRepository {
  Future<NotificationsPageModel> getNotifications(NotificationsQueryModel query);

  Future<MarkReadResultModel> markAsRead({required NotificationId id});

  Future<MarkAllReadResultModel> markAllAsRead(MarkAllReadParams params);

  Future<int> getUnreadCount();
}
