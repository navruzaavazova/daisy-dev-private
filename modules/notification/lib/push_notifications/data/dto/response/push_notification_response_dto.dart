import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_notification_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PushNotificationResponseDto {
  const PushNotificationResponseDto({
    required this.detail,
  });

  factory PushNotificationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$PushNotificationResponseDtoFromJson(json);

  final String detail;
}
