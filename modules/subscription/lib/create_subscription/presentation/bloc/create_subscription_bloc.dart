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
  })  : _createSubscriptionUseCase = createSubscriptionUseCase,
        super(CreateSubscriptionState()) {
    on<SetCreateSubscriptionEvent>(_createSubscription);
    on<ResetCreateSubscriptionEvent>(_resetCreateSubscription);
  }

  final CreateSubscriptionUseCase _createSubscriptionUseCase;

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

  void _resetCreateSubscription(ResetCreateSubscriptionEvent event,
          Emitter<CreateSubscriptionState> emit) =>
      emit(
        state.copyWith(
          status: Statuses.initial,
        ),
      );
}
