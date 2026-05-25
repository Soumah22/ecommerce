import 'package:ecommerce/app/modules/Home/view/home.dart';
import 'package:flutter/material.dart';

time(BuildContext context){
  Future.delayed(Duration(seconds: 5),(){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => home()));
   // print("Bonjour, tout le monde ");
  });
}