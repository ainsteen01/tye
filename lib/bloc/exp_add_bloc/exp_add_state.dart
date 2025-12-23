part of'exp_add_bloc.dart';
abstract class ExpAddState {}

class ExpAddSuccessState extends ExpAddState {
  final AddExpenseSuccess addExpenseSuccess;
  ExpAddSuccessState(this.addExpenseSuccess);
}

class EventAddFailState extends ExpAddState {
  final AddExpenseFail expenseFail;
  EventAddFailState(this.expenseFail);
}

class ExpAddLoader extends ExpAddState{

}

class ExpInitialState extends ExpAddState{}


class ExpAddOtherError extends ExpAddState{
  final String other;
  ExpAddOtherError(this.other);
}