part of 'relaxation_goal_bloc.dart';

@freezed
abstract class RelaxationGoalState with _$RelaxationGoalState {
  const factory RelaxationGoalState({
    @Default(Statuses.initial) Statuses status,
    RelaxationGoalModel? goal,
    String? message,
    Failure? error,
  }) = _RelaxationGoalState;

  const RelaxationGoalState._();
}
