part of 'expense_bloc.dart';

abstract class ExpenseEvent {
  const ExpenseEvent();
}

class ExpenseFetchEvent extends ExpenseEvent {
  final String mobNum;
  const ExpenseFetchEvent(this.mobNum);
}
