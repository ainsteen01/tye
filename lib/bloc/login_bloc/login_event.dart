part of 'login_bloc.dart';
abstract class LoginEvent{}

class ValidateLoginEvent extends LoginEvent{
  final String mobNumber;
  ValidateLoginEvent(this.mobNumber);
}