import 'package:ecommerce/app/components/button_component.dart';
import 'package:ecommerce/app/components/space.dart';
import 'package:ecommerce/app/components/text_component.dart';
import 'package:ecommerce/app/modules/getstarted/view/getstarted.dart';
import 'package:ecommerce/app/modules/productpage/view/productpage.dart';
import 'package:ecommerce/utils/colors.dart';
import 'package:flutter/material.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextComponents(txt: "Payment",fwtxt: FontWeight.bold,family: "Bold",sizetxt: 20),
        centerTitle: true,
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
              Icon(Icons.check_circle,color: Colors.green,size: 180,),
              h(20),
              TextComponents(txt: "Payment Successful!",sizetxt: 35,fwtxt: FontWeight.bold,family: "Bold",),
              h(20),
              TextComponents(txt: "Thank you for your purchase.",aligntxt: TextAlign.center,sizetxt: 20,),
              h(150),
              InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Productpage(),));
                  },
                  child: ButtonCompenent(textButton: "Back to home",buttonColor: mainColor,))
            ],
          ),
        ),
      ),
    );
  }
}
