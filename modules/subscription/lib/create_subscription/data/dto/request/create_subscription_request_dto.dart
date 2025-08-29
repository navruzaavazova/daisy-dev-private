import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_subscription_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CreateSubscriptionRequestDto {
  const CreateSubscriptionRequestDto( {
    required this.paymentMethodId,
  });

  final String paymentMethodId;

  Map<String, dynamic> toJson() => _$CreateSubscriptionRequestDtoToJson(this);
}
