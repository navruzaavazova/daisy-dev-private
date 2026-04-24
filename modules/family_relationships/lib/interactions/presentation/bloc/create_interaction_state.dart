part of 'create_interaction_bloc.dart';

@freezed
abstract class CreateInteractionState with _$CreateInteractionState {
  const factory CreateInteractionState({
    @Default(Statuses.initial) Statuses status,
    InteractionModel? model,
    Failure? error,
  }) = _CreateInteractionState;
  const CreateInteractionState._();
}
