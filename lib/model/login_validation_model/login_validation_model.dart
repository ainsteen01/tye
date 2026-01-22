import 'login_validation_fail_model.dart';
import 'login_validation_success.dart';

sealed class LoginValidationModel{
  const LoginValidationModel();
}

class LoginValidationSuccess extends LoginValidationModel{
  final List<LoginValidationSuccessModel> loginValidationSuccessModel;
  const LoginValidationSuccess(this.loginValidationSuccessModel);
}

class LoginValidationFail extends LoginValidationModel{
  final LoginValidationFailModel loginValidationFailModel;
  const LoginValidationFail(this.loginValidationFailModel);
}