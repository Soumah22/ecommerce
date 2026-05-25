import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/connexion/view/login.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: homeBg,
      ),
      body: Container(
        padding: EdgeInsets.only(left: 20,right: 20),
        color: homeBg,
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            TextComponents(txt: "Welcome",sizetxt: 35,fwtxt: FontWeight.bold,family: "Bold",),
            TextComponents(txt: "Manmode Shopping House",sizetxt: 18,),
            h(55),
            Image.asset("assets/images/home.png",scale: 2,),
            h(80),
            ButtonCompenent(textButton: "Sign up",buttonColor: mainColor,),
            h(20),
            InkWell(
                onTap:  () {
                  Navigator.push(context,MaterialPageRoute(builder: (context) => login(),));
                },
                child: ButtonCompenent(textButton: "Login",buttonColor: loginButtoncolor,)),
            h(45),
            TextComponents(txt: "No, Thanks"),
          ],
        ),
      ),
    );
  }
}
