import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_item_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NotificationItemDto {
  const NotificationItemDto({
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

  factory NotificationItemDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemDtoFromJson(json);

  final String id;
  final String category;
  final String title;
  final String? subtitle;
  final DateTime? createdAt;
  final bool isRead;
  final String? deepLink;
  final String? entityType;
  final String? entityId;
}
