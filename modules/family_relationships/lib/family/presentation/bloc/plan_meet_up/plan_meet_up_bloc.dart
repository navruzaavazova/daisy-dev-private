import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'plan_meet_up_event.dart';
part 'plan_meet_up_state.dart';
part 'plan_meet_up_bloc.freezed.dart';

/// Owns submission of the Plan Meet-up form: idle → loading → success/error.
///
/// The network call is intentionally stubbed for now (see [_submit]); when the
/// API is ready, inject a `SubmitMeetUpUseCase` here and replace the delay with
/// `result.fold(...)` exactly like `CreateInteractionBloc`.
class PlanMeetUpBloc extends BaseBloc<PlanMeetUpEvent, PlanMeetUpState> {
  PlanMeetUpBloc() : super(const PlanMeetUpState()) {
    on<SubmitMeetUpEvent>(_submit);
  }

  Future<void> _submit(
    SubmitMeetUpEvent event,
    Emitter<PlanMeetUpState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    // TODO(api): replace with SubmitMeetUpUseCase(params).fold(...).
    await Future<void>.delayed(const Duration(milliseconds: 600));

    emit(state.copyWith(status: Statuses.success, params: event.params));
  }
}
