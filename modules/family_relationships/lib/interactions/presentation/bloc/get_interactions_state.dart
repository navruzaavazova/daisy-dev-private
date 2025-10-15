part of 'get_interactions_bloc.dart';

@freezed
abstract class GetInteractionsState with _$GetInteractionsState {
  const factory GetInteractionsState({
    @Default(Statuses.initial) Statuses status,
    GetInteractionsModel? model,
    Failure? error,
  }) = _GetInteractionsState;
  const GetInteractionsState._();
}

