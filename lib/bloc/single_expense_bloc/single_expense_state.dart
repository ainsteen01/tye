
part of 'single_expense_bloc.dart';

abstract class SingleExpenseState{
  const SingleExpenseState();
}

class SingleExpenseInitialState extends SingleExpenseState{
  const SingleExpenseInitialState();
}

class SingleExpenseLoaderState extends SingleExpenseState{
  const SingleExpenseLoaderState();
}

class SingleExpenseSuccessState extends SingleExpenseState{
  final SingleExpenseModelSuccess singleExpenseModelSuccess;
  const SingleExpenseSuccessState(this.singleExpenseModelSuccess);
}

class SingleExpenseFailState extends SingleExpenseState{
  final SingleExpenseModelFail singleExpenseModelFail;
  const SingleExpenseFailState(this.singleExpenseModelFail);
}