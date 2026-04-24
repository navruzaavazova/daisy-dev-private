import 'package:subscription/subscription.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'create_subscription_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CreateSubscriptionResponse extends BaseResponse<CreateSubscriptionDto> {
  CreateSubscriptionResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory CreateSubscriptionResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateSubscriptionResponseFromJson(json);
}
