import 'package:tye/model/single_expense_model/singel%20_expense_success.dart';
import 'package:tye/model/single_expense_model/single_expense_fail.dart';

sealed class SingleExpenseModel{
  const SingleExpenseModel();
}

class SingleExpenseModelSuccess extends SingleExpenseModel{
  final SingleExpense singleExpense;
  const SingleExpenseModelSuccess(this.singleExpense);
}

class SingleExpenseModelFail extends SingleExpenseModel{
  final SingleExpenseFailModel singleExpenseFailModel;
  const SingleExpenseModelFail(this.singleExpenseFailModel);
}