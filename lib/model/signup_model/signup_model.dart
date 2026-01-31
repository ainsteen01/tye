import 'package:tye/model/signup_model/signup_fail_model.dart';
import 'package:tye/model/signup_model/signup_success_model.dart';

sealed class SignUpModel{
  const SignUpModel();
}

class SignUpSuccess extends SignUpModel{
  final SignUpSuccessModel signUpSuccessModel;
  const SignUpSuccess(this.signUpSuccessModel);
}

class SignUpFail extends SignUpModel{
  final SignUpFailModel signUpFailModel;
  const SignUpFail(this.signUpFailModel);
}