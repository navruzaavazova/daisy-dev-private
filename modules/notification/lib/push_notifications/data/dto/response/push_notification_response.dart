import 'package:notification/notification.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'push_notification_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PushNotificationResponse extends BaseResponse<PushNotificationDto> {
  PushNotificationResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory PushNotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$PushNotificationResponseFromJson(json);
}
