import 'dart:convert';

import '../../model/signup_model/signup_fail_model.dart';
import '../../model/signup_model/signup_model.dart';
import 'package:http/http.dart'as http;

import '../../model/signup_model/signup_success_model.dart';

class SignUpRepository{
  Future<SignUpModel> doSignUp(
      String userName, 
      String mobNum
      ) async {
    final uri = Uri.parse("https://fastapi-supabase-qwzm.onrender.com/users");
    final request  = await http.post(uri ,
    body: jsonEncode({"name": userName, "mobile": mobNum, "role": "user"}),
      headers: {"Content-Type":"application/json"}
    );

    if(request.statusCode == 200){
      return SignUpSuccess(SignUpSuccessModel.fromJson(jsonDecode(request.body)));
    }else{
      return SignUpFail(SignUpFailModel.fromJson(jsonDecode(request.body)));
    }
  }
}