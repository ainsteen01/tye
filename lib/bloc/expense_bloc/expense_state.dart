part of 'expense_bloc.dart';

abstract class ExpenseState {}

class ExpenseInitialSate extends ExpenseState {}

class ExpenseLoaderState extends ExpenseState {}

class ExpenseSuccessState extends ExpenseState {
  final ExpenseSuccess expenseSuccess;
  ExpenseSuccessState(this.expenseSuccess);
}

class ExpenseFailState extends ExpenseState {
  final ExpenseFail expenseFail;
  ExpenseFailState(this.expenseFail);
}
