import 'dart:convert';

import '../../model/analysis_model/analysis_model.dart';
import 'package:http/http.dart'as http;

import '../../model/analysis_model/analysis_success_model.dart';
class AnalysisRepository {
  Future<AnalysisModel> fetchAnalysisData(String mobNum , String fDate, String tDate) async {
    final uri = Uri.parse("https://fastapi-supabase-qwzm.onrender.com/items/ai-analysis/$mobNum/$fDate/$tDate");
    final request = await http.get(uri , headers: {"Content-Type":"application/json"});
   // print("fetchAnalysisData");
   // print(request.body);
    if(request.statusCode == 200){
      return AnalysisWorkingModel(AnalysisModelSuccess.fromJson(jsonDecode(request.body)));
    }else{
      return AnalysisFailModel("Error");
    }
  }
}