
import 'expense_model_success.dart';

sealed class ExpenseModel{
  const ExpenseModel();
}

class ExpenseSuccess extends ExpenseModel{
  final List<ExpenseSuccessModel> expenseSuccessModel;
  const ExpenseSuccess(this.expenseSuccessModel);
}

class ExpenseFail extends ExpenseModel{
  final String error;
  const ExpenseFail(this.error);
}