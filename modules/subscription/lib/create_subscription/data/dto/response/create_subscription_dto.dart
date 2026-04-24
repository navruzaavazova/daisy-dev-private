import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_subscription_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CreateSubscriptionDto {
  const CreateSubscriptionDto({
    required this.stripeSubscriptionId,
    required this.status,
    required this.currentPeriodEnd,
  });
  factory CreateSubscriptionDto.fromJson(Map<String, dynamic> json) => _$CreateSubscriptionDtoFromJson(json);

  final String stripeSubscriptionId;
  final String status;
  final String currentPeriodEnd;
}
