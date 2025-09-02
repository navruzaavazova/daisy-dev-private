import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_status_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SubscriptionStatusResponseDto {
  const SubscriptionStatusResponseDto({
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.status,
    this.currentPeriodEnd,
    this.createdAt,
    this.updatedAt,

  });
  factory SubscriptionStatusResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusResponseDtoFromJson(json);

  final String? stripeCustomerId;
  final String? stripeSubscriptionId;
  final String? status;
  final DateTime? currentPeriodEnd;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
