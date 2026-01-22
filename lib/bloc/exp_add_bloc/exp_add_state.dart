part of'exp_add_bloc.dart';
abstract class ExpAddState {
  const ExpAddState();
}

class ExpAddSuccessState extends ExpAddState {
  final AddExpenseSuccess addExpenseSuccess;
  const ExpAddSuccessState(this.addExpenseSuccess);
}

class EventAddFailState extends ExpAddState {
  final AddExpenseFail expenseFail;
  const EventAddFailState(this.expenseFail);
}

class ExpAddLoader extends ExpAddState{
const ExpAddLoader();
}

class ExpInitialState extends ExpAddState{
  const ExpInitialState();
}


class ExpAddOtherError extends ExpAddState{
  final String other;
  const ExpAddOtherError(this.other);
}