import 'package:freezed_annotation/freezed_annotation.dart';

part 'cancel_subscription_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CancelSubscriptionRequestDto {
  const CancelSubscriptionRequestDto( {
    required this.deferredCancellation, 
  });

  final bool deferredCancellation;

  Map<String, dynamic> toJson() => _$CancelSubscriptionRequestDtoToJson(this);
}
