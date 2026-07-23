import 'package:notification/notification.dart';

class MarkAllReadParams {
  const MarkAllReadParams({
    this.category,
  });

  /// `null` — пометить прочитанными все категории.
  final NotificationCategory? category;
}
