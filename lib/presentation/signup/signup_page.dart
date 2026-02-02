import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/signup_bloc/signup_bloc.dart';
import 'package:tye/presentation/login/login_page.dart';

import '../../utils.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  TextEditingController userNameController  = TextEditingController();
  TextEditingController mobNumController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      listener: (BuildContext context, SignUpState state) {
        if(state is SignUpLoaderState){
          showProgressDialog(context);
        }else{
        //  Navigator.pop(context);
        }
        if(state is SignUpSuccessState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("USER CREATED SUCCESSFULLY")));
          Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
        }else if (state is SignUpEmptyError){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error.toString())));
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             const SizedBox(height: 30,),
               Center(child: Image.asset("assets/signup_image.jpg")),
              const SizedBox(height: 30,),
              const  Center(child: Text("Sign Up", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w700),)),
              const SizedBox(height: 10,),
              const Text("Inorder to use this app please create an account", style: TextStyle(color: Colors.grey),),
              const SizedBox(height: 20,),
              const Text("Username"),
              const SizedBox(height: 5,),
              TextField(
                controller: userNameController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.supervised_user_circle),
                  hint: const Text("Enter name"),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey)
                  )
                ),
              ),
              const SizedBox(height: 20,),
              const Text("Mobile number"),
              const SizedBox(height: 5,),
              TextField(
                maxLength: 10,
                controller: mobNumController,
                decoration: InputDecoration(
                  counterText: "",
                  prefixIcon: Icon((Icons.mobile_screen_share_rounded)),
                  hint: const Text("Enter mobile number"),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color:Colors.grey),
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              Spacer(flex: 1,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(onPressed: (){
                    context.read<SignUpBloc>().add(DoSignUpEvent(userNameController.text, mobNumController.text));
                  },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      child:const Text("Submit")),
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
