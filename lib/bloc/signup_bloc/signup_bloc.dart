
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/repository/signup_repository/signup_repository.dart';

import '../../model/signup_model/signup_model.dart';

part 'signup_event.dart';
part 'signup_state.dart';
class SignUpBloc extends Bloc<SignUpEvent, SignUpState>{
  final SignUpRepository signUpRepository;
  SignUpBloc(this.signUpRepository):super(const SignUpInitialState()){
    on<DoSignUpEvent>((event , emit) async {
      if(event.userName.isNotEmpty && event.mobNum.isNotEmpty){
        emit(const SignUpLoaderState());
        final request = await signUpRepository.doSignUp(event.userName, event.mobNum);
        if(request is SignUpSuccess){
          emit(SignUpSuccessState(request));
        }else if (request is SignUpFail){
          emit(SignUpFailState(request));
        }
      }else{
        emit(SignUpEmptyError("Empty fields not allowed"));
      }
    });
  }
}