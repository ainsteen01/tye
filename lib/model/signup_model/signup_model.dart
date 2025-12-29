import 'package:tye/model/signup_model/signup_fail_model.dart';
import 'package:tye/model/signup_model/signup_success_model.dart';

sealed class SignUpModel{}

class SignUpSuccess extends SignUpModel{
  final SignUpSuccessModel signUpSuccessModel;
  SignUpSuccess(this.signUpSuccessModel);
}

class SignUpFail extends SignUpModel{
  final SignUpFailModel signUpFailModel;
  SignUpFail(this.signUpFailModel);
}