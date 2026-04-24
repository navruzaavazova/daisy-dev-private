import 'package:freezed_annotation/freezed_annotation.dart';

part 'resume_subscription_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResumeSubscriptionDto {
  const ResumeSubscriptionDto({
    required this.detail,
    required this.status,
  });
  factory ResumeSubscriptionDto.fromJson(Map<String, dynamic> json) => _$ResumeSubscriptionDtoFromJson(json);

  final String detail;
  final String status;
}
