import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

part 'resume_subscription_event.dart';
part 'resume_subscription_state.dart';
part 'resume_subscription_bloc.freezed.dart';

class ResumeSubscriptionBloc
    extends BaseBloc<ResumeSubscriptionEvent, ResumeSubscriptionState> {
  ResumeSubscriptionBloc({
    required ResumeSubscriptionUseCase resumeSubscriptionUseCase,
  })  : _resumeSubscriptionUseCase = resumeSubscriptionUseCase,
        super(ResumeSubscriptionState()) {
    on<SetResumeSubscriptionEvent>(_cancelSubscription);
  }
  final ResumeSubscriptionUseCase _resumeSubscriptionUseCase;

  Future<void> _cancelSubscription(SetResumeSubscriptionEvent event,
      Emitter<ResumeSubscriptionState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _resumeSubscriptionUseCase(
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
          resumeSubscriptionModel: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
