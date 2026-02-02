import 'dart:convert';

import '../../model/flitered_transaction_model/filtered_transaction_model.dart';
import 'package:http/http.dart'as http;

import '../../model/flitered_transaction_model/flitered_transaction_success_model.dart';
import '../../utils.dart';

class FilterTransactionRepository {

  Future<FilteredTransactionModel> getFilterTransactions(String mobNum ,
      String startDate, String endDate) async {
    final uri = Uri.parse("${APP_BASE_URL}items/filter?mobile=$mobNum&start_date=${startDate.trim()}&end_date=${endDate.trim()}");
    final request  = await http.get(uri,headers: {"Content-Type":"application/json"});
// print("FilterTransactionRepository ${request.body}");
// print("$uri");
// print("startDate $startDate");
// print("end_date $endDate");
    var data = jsonDecode(request.body);
    var s = data.toString();
    if(request.statusCode == 200 && s.contains("description")){
      print("success");
      return FilteredTransactionSuccess(FilteredTransactionSuccessModel.fromJson(jsonDecode(request.body)));
    }else{
      print("fail");
      return FilteredTransactionFail(request.body);
    }

  }
}