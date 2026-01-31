import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/login_bloc/login_bloc.dart';
import 'package:tye/presentation/home/home_page.dart';
import 'package:tye/presentation/signup/signup_page.dart';

import '../../shared.dart';
import '../../utils.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isDialogOpen = false;
  SharedData shared= SharedData();
  TextEditingController mobNumController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (BuildContext context, LoginState state) {
        if(state is LoginLoader){
          _isDialogOpen = true;
          showProgressDialog(context);
        }else{
          if (_isDialogOpen) {
            Navigator.of(context, rootNavigator: true).pop();
            _isDialogOpen = false;
          }
        }


        if(state is LoginSuccessState){
         // print("SET setLoginFlag and mobile number : ${mobNumController.text}");
         setLoginFlag(true, mobNumController.text);
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage(mobNum: mobNumController.text ,)));
        }else if(state is LoginFailState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.loginValidationFail.loginValidationFailModel.detail)));
        }else if (state is LoginEmptyState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.loginEmpty)));
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50,),
              Center(child: Image.asset("assets/login_icon_new.jpg")),
              const Center(child: Text("Login", style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w800),)),
              const Divider(),
              const SizedBox(height: 20,),
              const Text("Enter Mobile number", style: TextStyle(color:  Colors.black, fontSize: 13),),
              SizedBox(height: 10,),
              TextField(
                maxLength: 10,
                controller: mobNumController,
                decoration: InputDecoration(
                    counterText: "",
                    prefixIcon: Icon((Icons.mobile_screen_share_rounded), color: Colors.blue,),
                    hint: const Text("Enter mobile number"),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black12),
                        borderRadius: BorderRadius.circular(5)
                    )
                ),
              ),
              SizedBox(height: 20,),
              Center(

                  child:
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    const Text("Do not have an account ? ", style: TextStyle(fontWeight: FontWeight.w300),),
                    InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> SignupPage()));
                        },
                        child: const Text(" SIGNUP", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w700),))
                  ],)
                  ),
              Spacer(flex: 1,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(onPressed: (){
                    context.read<LoginBloc>().add(ValidateLoginEvent(mobNumController.text));
                  },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      child: const Text("Submit", style: TextStyle(fontWeight: FontWeight.w700),)),
                ),
              ),
              SizedBox(height: 30,)
            ],
          ),
        ),
      ),
    );
  }
}
