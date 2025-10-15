import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'create_interaction_event.dart';
part 'create_interaction_state.dart';
part 'create_interaction_bloc.freezed.dart';

class CreateInteractionBloc
    extends BaseBloc<CreateInteractionEvent, CreateInteractionState> {
  CreateInteractionBloc({
    required CreateInteractionUseCase createInteractionUseCase,
  })  : _createInteractionUseCase = createInteractionUseCase,
        super(CreateInteractionState()){
          on<SetCreateInteractionEvent>(_createInteraction);
        }

  final CreateInteractionUseCase _createInteractionUseCase;

  Future<void> _createInteraction(
    SetCreateInteractionEvent event,
    Emitter<CreateInteractionState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _createInteractionUseCase(
      CreateInteractionUseCaseParams(
        contactName: event.contactName,
        interactionType: event.interactionType,
        emotionalState: event.emotionalState,
        comment: event.comment,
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
          model: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
