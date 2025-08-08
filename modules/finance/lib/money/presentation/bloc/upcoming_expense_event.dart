part of 'upcoming_expense_bloc.dart';

@immutable
abstract class UpcomingExpenseEvent {
  const UpcomingExpenseEvent();
}

class SetUpcomingExpenseEvent extends UpcomingExpenseEvent {
  const SetUpcomingExpenseEvent();
}

class AddUpcomingExpenseEvent extends UpcomingExpenseEvent {
  const AddUpcomingExpenseEvent(this.expense);
  final UpcomingExpenseModel expense;
}

class RemoveUpcomingExpenseEvent extends UpcomingExpenseEvent {
  const RemoveUpcomingExpenseEvent(this.expense);
  final UpcomingExpenseModel expense;
}
