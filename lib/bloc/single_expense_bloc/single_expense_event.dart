part of 'single_expense_bloc.dart';
abstract class SingleExpenseEvent{}

class SingleExpenseFetchEvent extends SingleExpenseEvent{
  final String userId;
  SingleExpenseFetchEvent(this.userId);
}