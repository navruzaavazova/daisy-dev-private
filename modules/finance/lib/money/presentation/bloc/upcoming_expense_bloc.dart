import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'upcoming_expense_event.dart';
part 'upcoming_expense_state.dart';
part 'upcoming_expense_bloc.freezed.dart';

class UpcomingExpenseBloc
    extends BaseBloc<UpcomingExpenseEvent, UpcomingExpenseState> {
  UpcomingExpenseBloc() : super(UpcomingExpenseState()) {
    on<UpcomingExpenseEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
