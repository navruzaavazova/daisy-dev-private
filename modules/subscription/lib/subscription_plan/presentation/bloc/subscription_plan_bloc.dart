import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

part 'subscription_plan_event.dart';
part 'subscription_plan_state.dart';
part 'subscription_plan_bloc.freezed.dart';

class SubscriptionPlanBloc
    extends BaseBloc<SubscriptionPlanEvent, SubscriptionPlanState> {
  SubscriptionPlanBloc(
      {required SubscriptionPlanUseCase subscriptionPlanUseCase})
      : _subscriptionPlanUseCase = subscriptionPlanUseCase,
        super(SubscriptionPlanState()) {
    on<SetSubscriptionPlanEvent>(_getPlans);
  }

  final SubscriptionPlanUseCase _subscriptionPlanUseCase;
  Future<void> _getPlans(SetSubscriptionPlanEvent event,
      Emitter<SubscriptionPlanState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _subscriptionPlanUseCase(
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
          plans: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
