
import 'expense_model_success.dart';

sealed class ExpenseModel{}

class ExpenseSuccess extends ExpenseModel{
  final List<ExpenseSuccessModel> expenseSuccessModel;
  ExpenseSuccess(this.expenseSuccessModel);
}

class ExpenseFail extends ExpenseModel{
  final String error;
  ExpenseFail(this.error);
}