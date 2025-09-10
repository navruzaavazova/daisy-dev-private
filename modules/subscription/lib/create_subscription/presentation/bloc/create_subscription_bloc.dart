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
    required CardPayResultUseCase cardPayResultUseCase,
    required PlatformPayResultUseCase platformPayResultUseCase,
  })  : _platformPayResultUseCase = platformPayResultUseCase,
        _createSubscriptionUseCase = createSubscriptionUseCase,
        _cardPayResultUseCase = cardPayResultUseCase,
        super(CreateSubscriptionState()) {
    on<SetCreateSubscriptionEvent>(_createSubscription);
    on<SetCreatePmEvent>(_createPm);
    on<SetPlatformPmEvent>(_platformPay);
  }

  final CreateSubscriptionUseCase _createSubscriptionUseCase;
  final CardPayResultUseCase _cardPayResultUseCase;
  final PlatformPayResultUseCase _platformPayResultUseCase;

  Future<void> _createSubscription(SetCreateSubscriptionEvent event,
      Emitter<CreateSubscriptionState> emit) async {
    emit(
      state.copyWith(
        createStatus: Statuses.loading,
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
          createStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          createSubscriptionModel: CreateSubscriptionModel(
            stripeCustomerId: s.stripeCustomerId,
            status: s.status,
            currentPeriodEnd: s.currentPeriodEnd,
          ),
          createStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _createPm(
      SetCreatePmEvent event, Emitter<CreateSubscriptionState> emit) async {
    emit(
      state.copyWith(
        cardPayStatus: Statuses.loading,
      ),
    );
    final result = await _cardPayResultUseCase(
      NoParams(),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorDetail: f.message,
          cardPayStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        if (s == null) {
          emit(
            state.copyWith(
              cardPayStatus: Statuses.error,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            cardPayStatus: Statuses.success,
          ),
        );
        add(
          SetCreateSubscriptionEvent(
            paymentMethodId: s,
          ),
        );
      },
    );
  }

  Future<void> _platformPay(
      SetPlatformPmEvent event, Emitter<CreateSubscriptionState> emit) async {
    emit(
      state.copyWith(
        platformPayStatus: Statuses.loading,
      ),
    );
    final result = await _platformPayResultUseCase(
      PlatformPayResultUseCaseParams(
        paymentResult: event.paymentResult,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorDetail: f.message,
          platformPayStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        if (s == null) {
          emit(
            state.copyWith(
              platformPayStatus: Statuses.error,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            platformPayStatus: Statuses.success,
          ),
        );
        add(
          SetCreateSubscriptionEvent(
            paymentMethodId: s,
          ),
        );
      },
    );
  }
}
