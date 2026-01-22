part of 'single_expense_bloc.dart';
abstract class SingleExpenseEvent{
  const SingleExpenseEvent();
}

class SingleExpenseFetchEvent extends SingleExpenseEvent{
  final String mobNum;
  final String userId;
  const SingleExpenseFetchEvent(this.mobNum,this.userId);
}