import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

part 'notifications_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NotificationsResponse extends BaseResponse<NotificationsDataDto> {
  NotificationsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseFromJson(json);
}
