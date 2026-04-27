import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

part 'cancel_subscription_event.dart';
part 'cancel_subscription_state.dart';
part 'cancel_subscription_bloc.freezed.dart';

class CancelSubscriptionBloc
    extends BaseBloc<CancelSubscriptionEvent, CancelSubscriptionState> {
  CancelSubscriptionBloc({
    required CancelSubscriptionUseCase cancelUseCase,
  })  : _cancelUseCase = cancelUseCase,
        super(CancelSubscriptionState()) {
    on<SetCancelSubscriptionEvent>(_cancelSubscription);
  }
  final CancelSubscriptionUseCase _cancelUseCase;

  Future<void> _cancelSubscription(SetCancelSubscriptionEvent event,
      Emitter<CancelSubscriptionState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _cancelUseCase(
      CancelSubscriptionUseCaseParams(
        deferredCancellation: event.deferredCancellation,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
        ),
      ),
    );
  }
}
