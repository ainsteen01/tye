import 'dart:convert';

import '../../model/login_validation_model/login_validation_fail_model.dart';
import '../../model/login_validation_model/login_validation_model.dart';
import 'package:http/http.dart'as http;

import '../../model/login_validation_model/login_validation_success.dart';

class LoginValidatorRepository{

  Future<LoginValidationModel> validateLogin(String mobileNumber) async {
    final uri = Uri.parse("https://fastapi-supabase-qwzm.onrender.com/items?mobile=$mobileNumber");
    final request = await http.get(uri, headers: {"Content-Type":"application/json"});
    print(uri);
    print(request.body);
    if(request.statusCode == 200){
      final List<dynamic> decoded = jsonDecode(request.body);

      final List<LoginValidationSuccessModel> data = decoded
          .map((e) =>
          LoginValidationSuccessModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return LoginValidationSuccess(data);    }else{
      return LoginValidationFail(LoginValidationFailModel.fromJson(jsonDecode(request.body)));
    }
  }
}