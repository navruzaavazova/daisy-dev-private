part of 'edit_delete_interaction_bloc.dart';


@freezed
abstract class EditDeleteInteractionState with _$EditDeleteInteractionState {
  const factory EditDeleteInteractionState({
    @Default(Statuses.initial) Statuses status,
    InteractionModel? model,
    Failure? error,
  }) = _EditDeleteInteractionState;
  const EditDeleteInteractionState._();
}
