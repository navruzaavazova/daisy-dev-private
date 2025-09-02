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
  const GetUserPaymentSecretsEvent({
    required this.paymentMethodId,
  });
  final String paymentMethodId;
}

class ResetCreateSubscriptionEvent extends CreateSubscriptionEvent {}
