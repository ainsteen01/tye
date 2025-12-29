
import 'package:flutter/material.dart';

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