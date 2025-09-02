import 'package:freezed_annotation/freezed_annotation.dart';

part 'resume_subscription_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResumeSubscriptionResponseDto {
  const ResumeSubscriptionResponseDto({
    required this.detail,
    required this.status,
  });
  factory ResumeSubscriptionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ResumeSubscriptionResponseDtoFromJson(json);

  final String detail;
  final String status;
}
