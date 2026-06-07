import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';
import 'package:family_relationships/family/domain/use_case/submit_meet_up_use_case.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'plan_meet_up_event.dart';
part 'plan_meet_up_state.dart';
part 'plan_meet_up_bloc.freezed.dart';

/// Owns submission of the Plan Meet-up form: idle → loading → success/error.
/// Creates the meet-up as an event via [SubmitMeetUpUseCase] (`POST /events/`).
class PlanMeetUpBloc extends BaseBloc<PlanMeetUpEvent, PlanMeetUpState> {
  PlanMeetUpBloc({required SubmitMeetUpUseCase submitMeetUpUseCase})
      : _submitMeetUpUseCase = submitMeetUpUseCase,
        super(const PlanMeetUpState()) {
    on<SubmitMeetUpEvent>(_submit);
  }

  final SubmitMeetUpUseCase _submitMeetUpUseCase;

  Future<void> _submit(
    SubmitMeetUpEvent event,
    Emitter<PlanMeetUpState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    final result = await _submitMeetUpUseCase(event.params);

    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (createdId) => emit(
        state.copyWith(
          status: Statuses.success,
          params: event.params,
          createdEventId: createdId,
        ),
      ),
    );
  }
}
