part of 'signup_bloc.dart';

abstract class SignUpState{
  const SignUpState();
}

class SignUpInitialState extends SignUpState{
  const SignUpInitialState();
}

class SignUpLoaderState extends SignUpState{
  const SignUpLoaderState();
}

class SignUpSuccessState extends SignUpState{
  final SignUpSuccess signUpSuccess;
  const SignUpSuccessState(this.signUpSuccess);
}

class SignUpFailState extends SignUpState{
  final SignUpFail signUpFail;
  const SignUpFailState(this.signUpFail);
}

class SignUpEmptyError extends SignUpState{
  final String error;
  const SignUpEmptyError(this.error);
}