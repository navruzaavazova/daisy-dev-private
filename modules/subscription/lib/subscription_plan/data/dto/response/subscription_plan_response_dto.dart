import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_plan_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SubscriptionPlanResponseDto {
  const SubscriptionPlanResponseDto({
    required this.id,
    required this.name,
    required this.amount,
    required this.currency,
    required this.interval,
    this.trialPeriodDays,
    required this.description,
  });

  factory SubscriptionPlanResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanResponseDtoFromJson(json);

  final String id;
  final String name;
  final int amount;
  final String currency;
  final String interval;
  final int? trialPeriodDays;
  final String description;
}
