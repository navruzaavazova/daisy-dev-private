import 'package:subscription/subscription.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'resume_subscription_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ResumeSubscriptionResponse extends BaseResponse<ResumeSubscriptionDto> {
  ResumeSubscriptionResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ResumeSubscriptionResponse.fromJson(Map<String, dynamic> json) =>
      _$ResumeSubscriptionResponseFromJson(json);
}
