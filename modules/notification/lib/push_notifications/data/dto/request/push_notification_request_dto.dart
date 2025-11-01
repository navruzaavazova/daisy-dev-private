import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_notification_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class PushNotificationRequestDto {
  const PushNotificationRequestDto({
    required this.token,
    required this.platform,
  });
  final String token;
  final String platform;

  Map<String, dynamic> toJson() => _$PushNotificationRequestDtoToJson(this);
}

// Example json request
// {
//   "user": 0,
//   "activity": 0,
//   "source": "google_fit",
//   "value": 0,
//   "unit": "seconds"
// }
