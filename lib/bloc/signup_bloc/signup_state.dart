part of 'signup_bloc.dart';

abstract class SignUpState{}

class SignUpInitialState extends SignUpState{}

class SignUpLoaderState extends SignUpState{}

class SignUpSuccessState extends SignUpState{
  final SignUpSuccess signUpSuccess;
  SignUpSuccessState(this.signUpSuccess);
}

class SignUpFailState extends SignUpState{
  final SignUpFail signUpFail;
  SignUpFailState(this.signUpFail);
}

class SignUpEmptyError extends SignUpState{
  final String error;
  SignUpEmptyError(this.error);
}