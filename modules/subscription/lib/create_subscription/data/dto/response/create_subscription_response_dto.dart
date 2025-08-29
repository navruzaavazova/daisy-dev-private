import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_subscription_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CreateSubscriptionResponseDto {
  const CreateSubscriptionResponseDto({
    required this.stripeCustomerId,
    required this.status,
    required this.currentPeriodEnd,
    required this.clientSecret,
    required this.message,
  });
  factory CreateSubscriptionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateSubscriptionResponseDtoFromJson(json);

  final String stripeCustomerId;
  final String status;
  final String currentPeriodEnd;
  final String clientSecret;
  final String message;
}
