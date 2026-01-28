import 'package:flutter/material.dart';
import 'package:tye/presentation/login/login_page.dart';
import '../../customer _list.dart';
import '../../utils.dart';
import '../home/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool loginStatus = false;
  String mobNumber = "";

  @override
  void initState() {
    super.initState();
    getLoginStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // need to add a background image
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        Center(child: Image.asset("assets/tye_image.jpg"))
      ]),
    );
  }

  Future<void> getLoginStatus() async {
    if (await getLoginFlagStatus() == true) {
      setState(() {
        loginStatus = true;
        getMobNum();
      });
    } else {
      setState(() {
        loginStatus = false;
        getMobNum();
      });
    }
  }


  Future <void> getMobNum()async{
    var num = await getLoggedInNum();
     if(num?.isNotEmpty== true){
       setState(() {
         mobNumber = num.toString();
       });
     };
    Future.delayed(Duration(milliseconds: 500), () {
      loginStatus == true
          ? Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(mobNum: mobNumber)),
       // MaterialPageRoute(builder: (context) => CustomerList()),
      )
          : Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
       // MaterialPageRoute(builder: (context) => CustomerList()),
      );
    });
  }
}
