import 'package:common_base/common_base.dart';

class CreateSubscriptionUseCaseParams extends Equatable {
  const CreateSubscriptionUseCaseParams({
    required this.paymentMethodId,
  });
  final String paymentMethodId;

  @override
  List<Object?> get props => [paymentMethodId];
}
