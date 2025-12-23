import 'package:tye/model/single_expense_model/singel%20_expense_success.dart';
import 'package:tye/model/single_expense_model/single_expense_fail.dart';

sealed class SingleExpenseModel{}

class SingleExpenseModelSuccess extends SingleExpenseModel{
  final SingleExpense singleExpense;
  SingleExpenseModelSuccess(this.singleExpense);
}

class SingleExpenseModelFail extends SingleExpenseModel{
  final SingleExpenseFailModel singleExpenseFailModel;
  SingleExpenseModelFail(this.singleExpenseFailModel);
}