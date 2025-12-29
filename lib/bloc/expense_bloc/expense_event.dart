part of 'expense_bloc.dart';

abstract class ExpenseEvent {}

class ExpenseFetchEvent extends ExpenseEvent {
  String mobNum;
  ExpenseFetchEvent(this.mobNum);
}
