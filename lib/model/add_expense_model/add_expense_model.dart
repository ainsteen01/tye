import 'add_expense_success_model.dart';

sealed class AddExpenseModel{}

class AddExpenseSuccess extends AddExpenseModel{
  final AddTransactionResponse addTransactionResponse;
  AddExpenseSuccess(this.addTransactionResponse);
}

class AddExpenseFail extends AddExpenseModel{
  final String error;
  AddExpenseFail(this.error);
}