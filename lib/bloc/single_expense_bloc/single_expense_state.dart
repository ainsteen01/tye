
part of 'single_expense_bloc.dart';

abstract class SingleExpenseState{}

class SingleExpenseInitialState extends SingleExpenseState{}

class SingleExpenseLoaderState extends SingleExpenseState{
}

class SingleExpenseSuccessState extends SingleExpenseState{
  final SingleExpenseModelSuccess singleExpenseModelSuccess;
  SingleExpenseSuccessState(this.singleExpenseModelSuccess);
}

class SingleExpenseFailState extends SingleExpenseState{
  final SingleExpenseModelFail singleExpenseModelFail;
  SingleExpenseFailState(this.singleExpenseModelFail);
}