import 'package:freezed_annotation/freezed_annotation.dart';

part 'resume_subscription_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResumeSubscriptionRequestDto {
  const ResumeSubscriptionRequestDto( {
    required this.paymentMethodId,
  });

  final String paymentMethodId;

  Map<String, dynamic> toJson() => _$ResumeSubscriptionRequestDtoToJson(this);
}
