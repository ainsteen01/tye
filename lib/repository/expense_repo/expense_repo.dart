
import 'dart:convert';
import 'package:tye/model/expense_response/expense_model.dart';
import 'package:http/http.dart'as http;
import '../../model/expense_response/expense_model_success.dart';
import '../../utils.dart';

class ExpenseRepository{
  Future<ExpenseModel> fetchExpenses(String mobNum) async {
    final uri = Uri.parse("${APP_BASE_URL}items?mobile=$mobNum");
    final request = await http.get(uri);

    //print("ExpenseRepository ${request.body}");
    if(request.statusCode == 200){
      final List data = jsonDecode(request.body);

      final expenses = data
          .map((e) => ExpenseSuccessModel.fromJson(e))
          .toList();

      return ExpenseSuccess(expenses);
    }else{
      return ExpenseFail("Error fetching data");
    }
  }
}