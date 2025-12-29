part of 'signup_bloc.dart';

abstract class SignUpEvent{}

class DoSignUpEvent extends SignUpEvent{
  final String userName;
  final String mobNum;
  DoSignUpEvent(this.userName, this.mobNum);
}