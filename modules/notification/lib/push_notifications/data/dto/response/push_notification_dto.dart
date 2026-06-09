import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_notification_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PushNotificationDto {
  const PushNotificationDto({
    required this.id,
    required this.user,
    required this.token,
    required this.platform,
  });

  factory PushNotificationDto.fromJson(Map<String, dynamic> json) =>
      _$PushNotificationDtoFromJson(json);

  final int id;
  final int user;
  final String token;
  final String platform;
}
