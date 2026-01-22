
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/login_validation_model/login_validation_model.dart';
import '../../repository/login_validator_repository/login_validator_repository.dart';
part 'login_state.dart';
part 'login_event.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState>{
  final LoginValidatorRepository loginValidatorRepository;
  LoginBloc(this.loginValidatorRepository):super(const LoginInitialState()){
    on<ValidateLoginEvent>((event , emit) async {
      if(event.mobNumber.isNotEmpty){
        emit(const LoginLoader());
        final request = await loginValidatorRepository.validateLogin(event.mobNumber);
        if(request is LoginValidationSuccess){
          emit(LoginSuccessState(request));
        }else if (request is LoginValidationFail){
          emit(LoginFailState(request));
        }
      }else{
        emit(LoginEmptyState("Empty fields not allowed"));
      }
    });
  }
}