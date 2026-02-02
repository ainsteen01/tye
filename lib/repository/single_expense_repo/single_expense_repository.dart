import 'dart:convert';

import 'package:http/http.dart'as http;
import '../../model/single_expense_model/singel _expense_success.dart';
import '../../model/single_expense_model/single_expense_fail.dart';
import '../../model/single_expense_model/single_expense_model.dart';
import '../../utils.dart';

class SingleExpenseRepository {
  Future<SingleExpenseModel> fetchEachExpense(String  mobNum,String userID) async {
    final uri = Uri.parse("${APP_BASE_URL}items/$userID?mobile=$mobNum");
    final request = await http.get(uri,
    headers: {"Content-Type":"application/json"}
    );

    var data = jsonDecode(request.body);
//  print("SingleExpenseRepository : $uri");
    if(request.statusCode == 200){
      return SingleExpenseModelSuccess(SingleExpense.fromJson(data));
    }else{
      return SingleExpenseModelFail(SingleExpenseFailModel.fromJson(data));
    }
  }
}