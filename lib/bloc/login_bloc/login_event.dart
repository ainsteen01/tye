part of 'login_bloc.dart';
abstract class LoginEvent{
  const LoginEvent();
}

class ValidateLoginEvent extends LoginEvent{
  final String mobNumber;
  const ValidateLoginEvent(this.mobNumber);
}