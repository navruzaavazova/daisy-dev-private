part of 'upcoming_expense_bloc.dart';

@freezed
abstract class UpcomingExpenseState with _$UpcomingExpenseState {
  const factory UpcomingExpenseState({
    Failure? error,
    List<UpcomingExpenseModel>? expenses,
    @Default(Statuses.initial) Statuses status,
  }) = _UpcomingExpenseState;
  const UpcomingExpenseState._();
}
