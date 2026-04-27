import 'package:subscription/subscription.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'subscription_status_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SubscriptionStatusResponse extends BaseResponse<SubscriptionStatusDto> {
  SubscriptionStatusResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SubscriptionStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusResponseFromJson(json);
}
