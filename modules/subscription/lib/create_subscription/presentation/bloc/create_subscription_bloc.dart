import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

part 'create_subscription_event.dart';
part 'create_subscription_state.dart';
part 'create_subscription_bloc.freezed.dart';

class CreateSubscriptionBloc
    extends BaseBloc<CreateSubscriptionEvent, CreateSubscriptionState> {
  CreateSubscriptionBloc({
    required CreateSubscriptionUseCase createSubscriptionUseCase,
    required UserPaymentSecretsUseCase paymentSecretsUseCase,
  })  : _createSubscriptionUseCase = createSubscriptionUseCase,
        _paymentSecretsUseCase = paymentSecretsUseCase,
        super(CreateSubscriptionState()) {
    on<SetCreateSubscriptionEvent>(_createSubscription);
    on<ResetCreateSubscriptionEvent>(_resetCreateSubscription);
    on<GetUserPaymentSecretsEvent>(_getPaymentSecrets);
  }

  final CreateSubscriptionUseCase _createSubscriptionUseCase;
  final UserPaymentSecretsUseCase _paymentSecretsUseCase;

  Future<void> _createSubscription(SetCreateSubscriptionEvent event,
      Emitter<CreateSubscriptionState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _createSubscriptionUseCase(
      CreateSubscriptionUseCaseParams(
        paymentMethodId: event.paymentMethodId,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorDetail: f.message,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          createSubscriptionModel: CreateSubscriptionModel(
            stripeCustomerId: s.stripeCustomerId,
            status: s.status,
            currentPeriodEnd: s.currentPeriodEnd,
          ),
          status: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _getPaymentSecrets(GetUserPaymentSecretsEvent event,
      Emitter<CreateSubscriptionState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final secrets = await _paymentSecretsUseCase(
      NoParams(),
    );

    secrets.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorDetail: f.message,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        emit(
          state.copyWith(
            paymentSecrets: s,
            status: Statuses.success,
          ),
        );
        add(
          SetCreateSubscriptionEvent(
            paymentMethodId: event.paymentMethodId,
          ),
        );
      },
    );
  }

  void _resetCreateSubscription(ResetCreateSubscriptionEvent event,
          Emitter<CreateSubscriptionState> emit) =>
      emit(
        state.copyWith(
          status: Statuses.initial,
        ),
      );
}
