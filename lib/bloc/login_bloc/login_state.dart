part of 'login_bloc.dart';
abstract class LoginState{
  const LoginState();
}

class LoginInitialState extends LoginState{
  const LoginInitialState();
}

class LoginLoader extends LoginState{
  const LoginLoader();
}

class LoginSuccessState extends LoginState{
  final LoginValidationSuccess loginValidationSuccess;
  const LoginSuccessState(this.loginValidationSuccess);
}

class LoginFailState extends LoginState{
  final LoginValidationFail loginValidationFail;
  const LoginFailState(this.loginValidationFail);
}

class LoginEmptyState extends LoginState{
  final String loginEmpty;
  const LoginEmptyState(this.loginEmpty);
}