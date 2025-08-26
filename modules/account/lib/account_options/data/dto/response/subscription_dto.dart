import 'package:freezed_annotation/freezed_annotation.dart';
part 'subscription_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SubscriptionDto {
  const SubscriptionDto({
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.status,
    this.currentPeriodEnd,
    this.createdAt,
    this.updatedAt,
  });

  factory SubscriptionDto.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionDtoToJson(this);

  final String? stripeCustomerId;
  final String? stripeSubscriptionId;
  final String? status;
  final String? currentPeriodEnd;
  final String? createdAt;
  final String? updatedAt;
}
