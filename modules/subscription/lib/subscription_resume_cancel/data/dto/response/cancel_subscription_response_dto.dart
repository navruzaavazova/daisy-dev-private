import 'package:freezed_annotation/freezed_annotation.dart';

part 'cancel_subscription_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CancelSubscriptionResponseDto {
  const CancelSubscriptionResponseDto({
    this.detail,
  });
  factory CancelSubscriptionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CancelSubscriptionResponseDtoFromJson(json);

  final String? detail;

}
