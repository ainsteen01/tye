import 'dart:convert';

import 'package:http/http.dart'as http;

import '../../model/add_expense_model/add_expense_model.dart';
import '../../model/add_expense_model/add_expense_success_model.dart';
import '../../utils.dart';
class AddExpenseRepository{

  Future<dynamic> addExpense(
      String mobNum,
      String date, String cat, String desc , double amount
      ) async {
    final uris = Uri.parse("${APP_BASE_URL}items?mobile=$mobNum");
    final request = await http.post(uris,
        body: jsonEncode({
          "date": date,
          "category": cat,
          "description": desc,
          "amount": amount
        }),
        headers: {"Content-Type":"application/json"}
    );
// print({
//   "date": date,
//   "category": cat,
//   "description": desc,
//   "amount": amount
// });
//print(request.body);
    if(request.statusCode == 200){
      return AddExpenseSuccess(AddTransactionResponse.fromJson(jsonDecode(request.body)));
    }else{
      return AddExpenseFail("Error");
    }
  }

}