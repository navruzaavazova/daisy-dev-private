import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

part 'subscription_status_event.dart';
part 'subscription_status_state.dart';
part 'subscription_status_bloc.freezed.dart';

class SubscriptionStatusBloc
    extends BaseBloc<SubscriptionStatusEvent, SubscriptionStatusState> {
  SubscriptionStatusBloc(
      {required SubscriptionStatusUseCase subscriptionStatusUseCase})
      : _subscriptionStatusUseCase = subscriptionStatusUseCase,
        super(SubscriptionStatusState()) {
    on<SetSubscriptionStatusEvent>(_subscriptionStatus);
  }

  final SubscriptionStatusUseCase _subscriptionStatusUseCase;

  Future<void> _subscriptionStatus(SetSubscriptionStatusEvent event,
      Emitter<SubscriptionStatusState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _subscriptionStatusUseCase(
      NoParams(),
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
          subscriptionStatus: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
