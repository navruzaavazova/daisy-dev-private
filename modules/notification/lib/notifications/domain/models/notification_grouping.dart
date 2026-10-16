import 'package:notification/notification.dart';

/// Корзины, которые экран умеет переводить: всё остальное с бэка
/// приводится к ним.
const String notificationGroupToday = 'today';
const String notificationGroupYesterday = 'yesterday';
const String notificationGroupEarlier = 'earlier';

const List<String> _bucketOrder = [
  notificationGroupToday,
  notificationGroupYesterday,
  notificationGroupEarlier,
];

/// Бэк группирует по датам, поэтому на странице легко приходит по группе на
/// каждое уведомление — и «Earlier» рисовался над каждой карточкой.
/// Схлопываем всё в три корзины: один заголовок на промежуток.
///
/// Функция идемпотентна и заодно работает как merge: скормив ей группы уже
/// показанной страницы вместе с только что догруженными, получаем общий
/// список в правильном порядке и без дублей по id.
List<NotificationGroupModel> collapseNotificationGroups(
  List<NotificationGroupModel> groups, {
  DateTime? now,
}) {
  final today = _dateOnly(now ?? DateTime.now());
  final buckets = <String, List<NotificationModel>>{};
  final seenIds = <String>{};

  for (final group in groups) {
    for (final item in group.items) {
      if (!seenIds.add(item.id)) continue;

      final key = _bucketKey(group.key, item.createdAt, today);
      buckets.putIfAbsent(key, () => []).add(item);
    }
  }

  return [
    for (final key in _bucketOrder)
      if (buckets[key] case final items? when items.isNotEmpty) NotificationGroupModel(key: key, items: items),
  ];
}

/// Известный ключ группы с бэка авторитетнее локальной даты — он посчитан в
/// таймзоне профиля. Всё прочее (`2026-09-01` и подобное) раскладываем по
/// дате самого уведомления.
String _bucketKey(String groupKey, DateTime? createdAt, DateTime today) {
  if (_bucketOrder.contains(groupKey)) return groupKey;
  if (createdAt == null) return notificationGroupEarlier;

  final days = today.difference(_dateOnly(createdAt.toLocal())).inDays;

  return switch (days) {
    <= 0 => notificationGroupToday,
    1 => notificationGroupYesterday,
    _ => notificationGroupEarlier,
  };
}

DateTime _dateOnly(DateTime value) => DateTime(value.year, value.month, value.day);
