
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tye/presentation/splash/splash_screen.dart';

const PlannerBoxName = "expensePlannerBox";
const EmptyExpData = "No expenses found";
const LOGGED_IN_STATUS = "LOGGED_IN_STATUS";
const LOGGED_IN_MOB = "LOGGED_IN_MOB";
const APP_NAME = "Tye";
const APP_BASE_URL = "https://fastapi-supabase-qwzm.onrender.com/";

void showProgressDialog(BuildContext context){
 showDialog(context: context, builder: (context){
   return AlertDialog(
     title: Row(
       children: [
         CircularProgressIndicator(),
         SizedBox(width: 30,),
         Text("Please wait....", style: TextStyle(fontSize: 15),)
       ],
     ),
   );
 });
}


void showExitDialog(BuildContext context){
  showDialog(context: context, builder: (context){
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: Colors.white,
      icon: Icon(Icons.cloud_sync_outlined),
      title: Text("Logout"),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(onPressed: (){
            setLoginFlag(false , "");
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (context)=> SplashScreen()));
          },
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Colors.orange.shade200, foregroundColor: Colors.white),
              child: Text("YES")),
          ElevatedButton(onPressed: (){
            Navigator.pop(context);
          },
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Colors.green.shade200, foregroundColor: Colors.white),
              child: Text("NO"))
        ],
      ),
    );
  });
}


Future<void> setLoginFlag(value, mobNum) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool(LOGGED_IN_STATUS, value);
  await prefs.setString(LOGGED_IN_MOB, mobNum);
}

Future<bool?> getLoginFlagStatus() async {
  final SharedPreferences  prefs = await SharedPreferences.getInstance();
  return prefs.getBool(LOGGED_IN_STATUS);
}

Future<String?> getLoggedInNum() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(LOGGED_IN_MOB);
}


