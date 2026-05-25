import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/getstarted/view/getstarted.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Congratulation extends StatelessWidget {
  const Congratulation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          // padding: EdgeInsets.only(left: 20,right: 20),
          height: MediaQuery.of(context).size.height/1.5,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              //h(150),
              //Image.asset("assets/images/check.png",scale: 3.5,),
              Icon(Icons.check_circle,color: Colors.green,size: 200,),
              h(20),
              TextComponents(txt: "Congratulations!",sizetxt: 35,fwtxt: FontWeight.bold,family: "Bold",),
              h(20),
              TextComponents(txt: "Your account has been successfully created",aligntxt: TextAlign.center,sizetxt: 20,),
              h(100),
              InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Getstarted(),));
                  },
                  child: ButtonCompenent(textButton: "Continue Shopping",buttonColor: mainColor,))
            ],
          ),
        ),
      ),
    );
  }
}
