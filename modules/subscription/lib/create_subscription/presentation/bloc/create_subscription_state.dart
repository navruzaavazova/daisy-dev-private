part of 'create_subscription_bloc.dart';

@freezed
abstract class CreateSubscriptionState with _$CreateSubscriptionState {
  const factory CreateSubscriptionState({
    Failure? error,
    String? errorDetail,
    UserPaymentSecretsModel? paymentSecrets,
    CreateSubscriptionModel? createSubscriptionModel,
    @Default(Statuses.initial) Statuses status,
  }) = _CreateSubscriptionState;
  const CreateSubscriptionState._();
}
