import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notification/notification.dart';

part 'notification_group_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NotificationGroupDto {
  const NotificationGroupDto({
    required this.key,
    required this.items,
    this.date,
  });

  factory NotificationGroupDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationGroupDtoFromJson(json);

  final String key;
  final String? date;
  final List<NotificationItemDto> items;
}
