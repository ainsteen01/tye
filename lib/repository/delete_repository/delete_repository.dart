import 'dart:convert';
import '../../model/delete_model/delete_model.dart';
import 'package:http/http.dart' as http;
import '../../model/delete_model/delete_model_fail.dart';
import '../../model/delete_model/delete_model_success.dart';
import '../../utils.dart';
class DeleteRepository{

  Future<DeleteModel> deleteData(String mobNum,String userid) async {
    final uri = Uri.parse("${APP_BASE_URL}items/$userid?mobile=$mobNum");
    final request  = await http.delete(uri,
    headers: {"Content-Type":"application/json"}
    );
   // print(uri);
    final data =  jsonDecode(request.body);

    if(request.statusCode == 200){
      return DeleteSuccess(DeleteModelSuccess.fromJson(data));
    }else{
      return DeleteFail(DeleteModelError.fromJson(data));
    }
  }
}