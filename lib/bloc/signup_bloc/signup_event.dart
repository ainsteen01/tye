part of 'signup_bloc.dart';

abstract class SignUpEvent{
  const SignUpEvent();
}

class DoSignUpEvent extends SignUpEvent{
  final String userName;
  final String mobNum;
  const DoSignUpEvent(this.userName, this.mobNum);
}