import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/productpage/view/productpage.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Getstarted extends StatelessWidget {
  const Getstarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent ,
      ),
      body:Center(
        child: Container(
          padding: EdgeInsets.only(left: 20,right: 20),
          height: MediaQuery.of(context).size.height/1.3,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              //h(30),
              TextComponents(txt: "Let's get started with shopping!",sizetxt: 30,family: "Bold",fwtxt: FontWeight.bold,aligntxt: TextAlign.center,),
              h(15),
              TextComponents(txt: "Find it here, buy it now!",sizetxt: 19,fwtxt: FontWeight.bold,),
              h(50),
              Image.asset("assets/images/getstarted.png"),
              h(70),
              InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Productpage(),));
                  },
                  child: ButtonCompenent(textButton: "Get Started",buttonColor: mainColor,)),
            ],
          ),
        ),
      ) ,
    );
  }
}
