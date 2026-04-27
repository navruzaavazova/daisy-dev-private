import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_notification_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PushNotificationDto {
  const PushNotificationDto({
    required this.detail,
  });

  factory PushNotificationDto.fromJson(Map<String, dynamic> json) => _$PushNotificationDtoFromJson(json);

  final String detail;
}
