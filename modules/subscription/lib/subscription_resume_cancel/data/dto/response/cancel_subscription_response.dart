import 'package:subscription/subscription.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'cancel_subscription_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CancelSubscriptionResponse extends BaseResponse<CancelSubscriptionDto> {
  CancelSubscriptionResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory CancelSubscriptionResponse.fromJson(Map<String, dynamic> json) =>
      _$CancelSubscriptionResponseFromJson(json);
}
