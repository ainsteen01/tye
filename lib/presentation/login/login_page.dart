import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController mobNumController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            Center(child: Icon(Icons.login, color: Colors.amber,weight: 20,size: 150,)),
            SizedBox(height: 30,),
            Center(child: Text("Login", style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.w700),)),
            SizedBox(height: 10,),
            Text("Mobile number"),
            SizedBox(height: 5,),
            TextField(
              maxLength: 10,
              controller: mobNumController,
              decoration: InputDecoration(
                  counterText: "",
                  prefixIcon: Icon((Icons.mobile_screen_share_rounded)),
                  hint: Text("Enter mobile number"),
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
                child: ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    child: Text("Submit")),
              ),
            ),
            SizedBox(height: 30,)
          ],
        ),
      ),
    );
  }
}
