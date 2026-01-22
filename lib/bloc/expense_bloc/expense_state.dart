part of 'expense_bloc.dart';

abstract class ExpenseState {
  const ExpenseState();
}

class ExpenseInitialSate extends ExpenseState {
  const ExpenseInitialSate();
}

class ExpenseLoaderState extends ExpenseState {
  const ExpenseLoaderState();
}

class ExpenseSuccessState extends ExpenseState {
  final ExpenseSuccess expenseSuccess;
  const ExpenseSuccessState(this.expenseSuccess);
}

class ExpenseFailState extends ExpenseState {
  final ExpenseFail expenseFail;
  const ExpenseFailState(this.expenseFail);
}
