import 'dart:convert';

import 'package:http/http.dart'as http;
import '../../model/single_expense_model/singel _expense_success.dart';
import '../../model/single_expense_model/single_expense_fail.dart';
import '../../model/single_expense_model/single_expense_model.dart';

class SingleExpenseRepository {
  Future<SingleExpenseModel> fetchEachExpense(String userID) async {
    final uri = Uri.parse("https://fastapi-supabase-qwzm.onrender.com/items/$userID");
    final request = await http.get(uri,
    headers: {"Content-Type":"application/json"}
    );

    var data = jsonDecode(request.body);

    if(request.statusCode == 200){
      return SingleExpenseModelSuccess(SingleExpense.fromJson(data));
    }else{
      return SingleExpenseModelFail(SingleExpenseFailModel.fromJson(data));
    }
  }
}