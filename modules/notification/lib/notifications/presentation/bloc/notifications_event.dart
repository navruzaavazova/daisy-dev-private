part of 'notifications_bloc.dart';

@immutable
abstract class NotificationsEvent {
  const NotificationsEvent();
}

class FetchNotificationsEvent extends NotificationsEvent {
  const FetchNotificationsEvent({
    this.category,
    this.limit,
    this.tz,
    this.isRefresh = false,
  });

  final NotificationCategory? category;
  final int? limit;
  final String? tz;

  /// При pull-to-refresh не показываем полноэкранный лоадер.
  final bool isRefresh;
}

class LoadMoreNotificationsEvent extends NotificationsEvent {
  const LoadMoreNotificationsEvent();
}

class MarkNotificationReadEvent extends NotificationsEvent {
  const MarkNotificationReadEvent({
    required this.id,
  });

  final String id;
}

class MarkAllNotificationsReadEvent extends NotificationsEvent {
  const MarkAllNotificationsReadEvent({
    this.category,
  });

  final NotificationCategory? category;
}
