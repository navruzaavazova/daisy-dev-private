import 'package:subscription/subscription.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'subscription_plan_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SubscriptionPlanResponse extends BaseResponse<List<SubscriptionPlanDto>> {
  SubscriptionPlanResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SubscriptionPlanResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanResponseFromJson(json);
}
