import 'package:notification/notification.dart';

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.category,
    required this.title,
    required this.isRead,
    this.subtitle,
    this.createdAt,
    this.deepLink,
    this.entityType,
    this.entityId,
  });

  final String id;
  final NotificationCategory category;
  final String title;
  final String? subtitle;
  final DateTime? createdAt;
  final bool isRead;
  final String? deepLink;
  final String? entityType;
  final String? entityId;

  NotificationModel copyWith({
    String? id,
    NotificationCategory? category,
    String? title,
    String? subtitle,
    DateTime? createdAt,
    bool? isRead,
    String? deepLink,
    String? entityType,
    String? entityId,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      deepLink: deepLink ?? this.deepLink,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
    );
  }
}
