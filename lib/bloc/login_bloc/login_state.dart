part of 'login_bloc.dart';
abstract class LoginState{}

class LoginInitialState extends LoginState{}

class LoginLoader extends LoginState{}

class LoginSuccessState extends LoginState{
  final LoginValidationSuccess loginValidationSuccess;
  LoginSuccessState(this.loginValidationSuccess);
}

class LoginFailState extends LoginState{
  final LoginValidationFail loginValidationFail;
  LoginFailState(this.loginValidationFail);
}

class LoginEmptyState extends LoginState{
  final String loginEmpty;
  LoginEmptyState(this.loginEmpty);
}