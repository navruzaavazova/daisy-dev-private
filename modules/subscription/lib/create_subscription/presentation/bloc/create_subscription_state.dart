part of 'create_subscription_bloc.dart';

@freezed
abstract class CreateSubscriptionState with _$CreateSubscriptionState {
  const factory CreateSubscriptionState({
    Failure? error,
    String? errorDetail,
    UserPaymentSecretsModel? paymentSecrets,
    String? pmID,
    CreateSubscriptionModel? createSubscriptionModel,
    @Default(Statuses.initial) Statuses createStatus,
    @Default(Statuses.initial) Statuses cardPayStatus,
    @Default(Statuses.initial) Statuses platformPayStatus,

  }) = _CreateSubscriptionState;
  const CreateSubscriptionState._();
}
