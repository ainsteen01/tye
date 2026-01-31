import 'add_expense_success_model.dart';

sealed class AddExpenseModel{
  const AddExpenseModel();
}

class AddExpenseSuccess extends AddExpenseModel{
  final AddTransactionResponse addTransactionResponse;
  const AddExpenseSuccess(this.addTransactionResponse);
}

class AddExpenseFail extends AddExpenseModel{
  final String error;
  const AddExpenseFail(this.error);
}