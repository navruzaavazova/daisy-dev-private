import 'package:notification/notification.dart';

class NotificationsQueryModel {
  const NotificationsQueryModel({
    this.category,
    this.cursor,
    this.limit,
    this.tz,
  });

  final NotificationCategory? category;
  final String? cursor;
  final int? limit;

  /// IANA-таймзона, например `Europe/Tashkent`.
  final String? tz;
}
