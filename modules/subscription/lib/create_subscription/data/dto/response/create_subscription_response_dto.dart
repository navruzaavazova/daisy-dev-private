import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_subscription_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CreateSubscriptionResponseDto {
  const CreateSubscriptionResponseDto({
    required this.stripeSubscriptionId,
    required this.status,
    required this.currentPeriodEnd,

  });
  factory CreateSubscriptionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateSubscriptionResponseDtoFromJson(json);

  final String stripeSubscriptionId;
  final String status;
  final String currentPeriodEnd;

}
