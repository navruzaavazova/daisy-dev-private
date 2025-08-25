import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_result_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SubscriptionResultResponseDto {
  const SubscriptionResultResponseDto({required this.detail});
  factory SubscriptionResultResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionResultResponseDtoFromJson(json);

  final String detail;
}
