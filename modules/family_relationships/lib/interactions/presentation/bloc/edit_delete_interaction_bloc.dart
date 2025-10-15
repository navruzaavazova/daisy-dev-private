
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'edit_delete_interaction_event.dart';
part 'edit_delete_interaction_state.dart';
part 'edit_delete_interaction_bloc.freezed.dart';

class EditDeleteInteractionBloc extends BaseBloc<EditDeleteInteractionEvent, EditDeleteInteractionState> {
  EditDeleteInteractionBloc({
    required EditInteractionUseCase editInteractionUseCase,
    required DeleteInteractionUseCase deleteInteractionUseCase,
  })  : _editInteractionUseCase = editInteractionUseCase,
        _deleteInteractionUseCase = deleteInteractionUseCase,
        super(EditDeleteInteractionState()){
          on<SetEditInteractionEvent>(_editInteraction);
          on<SetDeleteInteractionEvent>(_deleteInteraction);
        }



  final EditInteractionUseCase _editInteractionUseCase;
  final DeleteInteractionUseCase _deleteInteractionUseCase;

  Future<void> _editInteraction(
    SetEditInteractionEvent event,
    Emitter<EditDeleteInteractionState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _editInteractionUseCase(
      EditInteractionUseCaseParams(
        interactionId: event.interactionId,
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

  Future<void> _deleteInteraction(
    SetDeleteInteractionEvent event,
    Emitter<EditDeleteInteractionState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _deleteInteractionUseCase(
      DeleteInteractionUseCaseParams(
        id: event.id,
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
