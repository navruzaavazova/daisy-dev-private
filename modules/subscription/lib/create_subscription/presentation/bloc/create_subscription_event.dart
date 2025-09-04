part of 'create_subscription_bloc.dart';

@immutable
abstract class CreateSubscriptionEvent {
  const CreateSubscriptionEvent();
}

class SetCreateSubscriptionEvent extends CreateSubscriptionEvent {
  const SetCreateSubscriptionEvent({
    required this.paymentMethodId,
  });
  final String paymentMethodId;
}

class GetUserPaymentSecretsEvent extends CreateSubscriptionEvent {
  const GetUserPaymentSecretsEvent();
}

class SetCreatePmEvent extends CreateSubscriptionEvent {
  const SetCreatePmEvent();
}

class SetPlatformPmEvent extends CreateSubscriptionEvent {
  const SetPlatformPmEvent({
    required this.paymentResult,
  });
  final Map<String, dynamic> paymentResult;
}
