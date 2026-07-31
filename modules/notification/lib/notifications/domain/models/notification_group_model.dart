import 'package:notification/notification.dart';

class NotificationGroupModel {
  const NotificationGroupModel({
    required this.key,
    required this.items,
    this.date,
  });

  /// Ключ группы с бэка: `today`, `yesterday`, `earlier` и т.п.
  final String key;
  final String? date;
  final List<NotificationModel> items;

  NotificationGroupModel copyWith({
    String? key,
    String? date,
    List<NotificationModel>? items,
  }) {
    return NotificationGroupModel(
      key: key ?? this.key,
      date: date ?? this.date,
      items: items ?? this.items,
    );
  }
}
