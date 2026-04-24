import 'package:freezed_annotation/freezed_annotation.dart';

part 'cancel_subscription_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CancelSubscriptionDto {
  const CancelSubscriptionDto({
    this.detail,
  });
  factory CancelSubscriptionDto.fromJson(Map<String, dynamic> json) => _$CancelSubscriptionDtoFromJson(json);

  final String? detail;
}
