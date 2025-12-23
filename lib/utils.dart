
import 'package:flutter/material.dart';

void showProgressDialog(BuildContext context){
 showDialog(context: context, builder: (context){
   return AlertDialog(
     title: Row(
       children: [
         CircularProgressIndicator(),
         SizedBox(width: 10,),
         Text("Please wait....")
       ],
     ),
   );
 });
}